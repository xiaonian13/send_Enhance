import socket
import threading
import os
import time
import cv2
import numpy as np
import glob
import tkinter as tk
from tkinter import filedialog

# ==========================================
# ⚙️ 硬件连接配置
# ==========================================
FPGA_IP = "192.168.1.10"
DATA_PORT = 8080
CMD_PORT = 8081

class ZenCamController:
    def __init__(self, root):
        self.root = root
        self.root.title("发图卡")
        self.root.geometry("450x380")
        self.root.configure(bg="#F7F7F7")
        self.root.resizable(False, False)
        
        # 核心状态变量
        self.image_paths = []
        self.is_uploading = False
        self.is_playing = False
        self.uploaded_count = 0
        
        self.build_ui()

    def build_ui(self):
        # 通用字体与颜色
        font_title = ("Microsoft YaHei", 12, "bold")
        font_body = ("Microsoft YaHei", 10)
        bg_color = "#F7F7F7"

        main_frame = tk.Frame(self.root, bg=bg_color, padx=30, pady=25)
        main_frame.pack(fill=tk.BOTH, expand=True)

        # 1. 寻境 (路径选择)
        tk.Label(main_frame, text="选择图片文件夹", font=font_title, bg=bg_color, fg="#333").pack(anchor="w", pady=(0,5))
        path_frame = tk.Frame(main_frame, bg=bg_color)
        path_frame.pack(fill=tk.X, pady=5)
        
        self.btn_select = tk.Button(path_frame, text="📂 浏览图库", font=font_body, relief=tk.FLAT, bg="#E0E0E0", command=self.select_folder)
        self.btn_select.pack(side=tk.LEFT, ipadx=10)
        
        self.lbl_path = tk.Label(path_frame, text="等待载入...", font=font_body, bg=bg_color, fg="#888")
        self.lbl_path.pack(side=tk.LEFT, padx=15)

        # 2. 溯流 (数据写入)
        tk.Label(main_frame, text="载入图片", font=font_title, bg=bg_color, fg="#333").pack(anchor="w", pady=(20,5))
        upload_frame = tk.Frame(main_frame, bg=bg_color)
        upload_frame.pack(fill=tk.X, pady=5)

        self.btn_upload = tk.Button(upload_frame, text="⬇ 开始载入", font=font_body, relief=tk.FLAT, bg="#C9D6DF", fg="#2C3E50", command=self.toggle_upload, width=12)
        self.btn_upload.pack(side=tk.LEFT)
        
        self.lbl_progress = tk.Label(upload_frame, text="0 / 0", font=font_body, bg=bg_color, fg="#555")
        self.lbl_progress.pack(side=tk.RIGHT)

        # 3. 绽放 (图像输出)
        tk.Label(main_frame, text="输出图片", font=font_title, bg=bg_color, fg="#333").pack(anchor="w", pady=(20,5))
        
        fps_frame = tk.Frame(main_frame, bg=bg_color)
        fps_frame.pack(fill=tk.X, pady=5)
        tk.Label(fps_frame, text="输出帧率:", font=font_body, bg=bg_color).pack(side=tk.LEFT)
        
        self.fps_var = tk.IntVar(value=30)
        self.fps_slider = tk.Scale(fps_frame, from_=1, to=400, orient=tk.HORIZONTAL, variable=self.fps_var, bg=bg_color, highlightthickness=0, showvalue=0, command=self.update_fps)
        self.fps_slider.pack(side=tk.LEFT, fill=tk.X, expand=True, padx=10)
        
        self.lbl_fps = tk.Label(fps_frame, text="30 FPS", font=font_body, bg=bg_color, fg="#D35400", width=6)
        self.lbl_fps.pack(side=tk.RIGHT)

        self.btn_play = tk.Button(main_frame, text="▶ 启 动 输 出", font=("Microsoft YaHei", 12), relief=tk.FLAT, bg="#526E7B", fg="white", command=self.toggle_play)
        self.btn_play.pack(fill=tk.X, pady=15, ipady=5)

    def update_fps(self, event=None):
        self.lbl_fps.config(text=f"{self.fps_var.get()} FPS")

    def select_folder(self):
        folder = filedialog.askdirectory()
        if folder:
            self.lbl_path.config(text=f"...{folder[-20:]}" if len(folder)>20 else folder)
            self.image_paths = glob.glob(os.path.join(folder, "*.[jp][pn][g]"))
            self.lbl_progress.config(text=f"0 / {len(self.image_paths)}")

    # ==========================
    # 数据流：单键启停逻辑 (已修复卡死Bug)
    # ==========================
    def toggle_upload(self):
        if not self.image_paths: return
        
        if not self.is_uploading:
            self.is_uploading = True
            self.btn_upload.config(text="⏹ 停止载入", bg="#ECAFB4")
            # 开启后台灌图线程
            threading.Thread(target=self._upload_thread, daemon=True).start()
        else:
            # 用户点击停止，仅修改标志位，由线程自己安全退出
            self.is_uploading = False

    def _upload_thread(self):
        self.uploaded_count = 0
        total = len(self.image_paths)
        
        try:
            sock_data = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            # 增加3秒超时机制，防止 FPGA 没响应时界面彻底卡死
            sock_data.settimeout(3.0) 
            sock_data.connect((FPGA_IP, DATA_PORT))
            sock_data.settimeout(None) # 连接成功后恢复阻塞模式
        except:
            # 连接失败，安全重置 UI
            self.root.after(0, self._reset_upload_ui)
            return

        for idx, path in enumerate(self.image_paths):
            # 每次发包前检查用户是否点击了停止
            if not self.is_uploading: 
                break 

            img = cv2.imread(path, cv2.IMREAD_GRAYSCALE)
            if img is not None:
                img_resized = cv2.resize(img, (256, 256))
                img_16bit = (img_resized.astype(np.uint16) << 8) | img_resized.astype(np.uint16)
                try:
                    sock_data.sendall(img_16bit.tobytes())
                    self.uploaded_count += 1
                    self.root.after(0, lambda c=self.uploaded_count: self.lbl_progress.config(text=f"{c} / {total}"))
                    time.sleep(0.05) 
                except:
                    break

        # 无论正常发完还是中途打断，都优雅关闭连接
        sock_data.close()
        # 交给主线程安全重置状态和按钮
        self.root.after(0, self._reset_upload_ui)

    # 专门用于重置 UI 状态的线程安全函数
    def _reset_upload_ui(self):
        self.is_uploading = False
        self.btn_upload.config(text="⬇ 开始载入", bg="#C9D6DF")

    # ==========================
    # 控制流：单键启停逻辑
    # ==========================
    def toggle_play(self):
        if self.uploaded_count == 0: return

        if not self.is_playing:
            self.is_playing = True
            self.btn_play.config(text="■ 停 止 输 出", bg="#8C4C46")
            threading.Thread(target=self._play_thread, daemon=True).start()
        else:
            self.is_playing = False
            self.btn_play.config(text="▶ 启 动 输 出", bg="#526E7B")
            self._send_command("STOP")

    def _play_thread(self):
        try:
            sock_cmd = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock_cmd.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
            sock_cmd.connect((FPGA_IP, CMD_PORT))
        except:
            self.toggle_play()
            return

        play_idx = 0
        target_time = time.perf_counter() 
        
        while self.is_playing:
            fps = self.fps_var.get()
            interval = 1.0 / fps if fps > 0 else 0.1

            try:
                sock_cmd.sendall(f"PLAY:{play_idx}".encode('utf-8'))
            except:
                break
            
            play_idx = (play_idx + 1) % self.uploaded_count
            
            # 高精度自旋定时器
            target_time += interval
            if time.perf_counter() > target_time:
                target_time = time.perf_counter()
            else:
                while time.perf_counter() < target_time: pass
            
        sock_cmd.close()

    def _send_command(self, cmd_str):
        try:
            sock_cmd = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock_cmd.connect((FPGA_IP, CMD_PORT))
            sock_cmd.sendall(cmd_str.encode('utf-8'))
            sock_cmd.close()
        except:
            pass

if __name__ == "__main__":
    root = tk.Tk()
    app = ZenCamController(root)
    root.mainloop()