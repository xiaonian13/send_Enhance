module cl_tx_remap (
    // Global       
    input TX_CLK,  // (i)

    // Register               
    input [15:0] TX_MODE,  // (i)

    // CL TX Signal            
    input        TX_PX_FVAL,  // (i)
    input        TX_PX_LVAL,  // (i)
    input [63:0] TX_PX_DATA,  // (i)

    // CL TX Data To PHY                   
    output [27:0] TX_X_DATA,  // (o)
    output [27:0] TX_Y_DATA,  // (o)
    output [27:0] TX_Z_DATA   // (o)
);


  // Local Parameters
  localparam P_M1T8 = 16'h0108;
  localparam P_M2T8 = 16'h0208;
  localparam P_M3T8 = 16'h0308;
  localparam P_M4T8 = 16'h0408;
  localparam P_M8T8 = 16'h0808;
  localparam P_M10T8 = 16'h0a08;

  localparam P_M1T10 = 16'h010A;
  localparam P_M2T10 = 16'h020A;
  localparam P_M3T10 = 16'h030A;
  localparam P_M4T10 = 16'h040A;
  localparam P_M8T10 = 16'h080A;

  localparam P_M1T12 = 16'h010C;
  localparam P_M2T12 = 16'h020C;
  localparam P_M3T12 = 16'h030C;
  localparam P_M4T12 = 16'h040C;
  localparam P_M8T12 = 16'h080C;

  localparam P_M1T14 = 16'h010E;
  localparam P_M1T16 = 16'h0110;


  // Internal Signals 
  reg [15:0] s_pixel_a;
  reg [15:0] s_pixel_b;
  reg [15:0] s_pixel_c;
  reg [15:0] s_pixel_d;
  reg [15:0] s_pixel_e;
  reg [15:0] s_pixel_f;
  reg [15:0] s_pixel_g;
  reg [15:0] s_pixel_h;
  reg [15:0] s_pixel_i;
  reg [15:0] s_pixel_j;

  reg [27:0] r_data_gen_x;
  reg [27:0] r_data_gen_y;
  reg [27:0] r_data_gen_z;

  reg [27:0] r_data_x_int;
  reg [27:0] r_data_y_int;
  reg [27:0] r_data_z_int;

  reg [27:0] r_data_to_dev_x;
  reg [27:0] r_data_to_dev_y;
  reg [27:0] r_data_to_dev_z;

  reg [27:0] r_tx_data_x;
  reg [27:0] r_tx_data_y;
  reg [27:0] r_tx_data_z;

  // ---------------------------------------------------------------------
  // CL TX Pixel
  // ---------------------------------------------------------------------
  always @(*) begin
    s_pixel_a = 16'b0;
    s_pixel_b = 16'b0;
    s_pixel_c = 16'b0;
    s_pixel_d = 16'b0;
    s_pixel_e = 16'b0;
    s_pixel_f = 16'b0;
    s_pixel_g = 16'b0;
    s_pixel_h = 16'b0;
    s_pixel_i = 16'b0;
    s_pixel_j = 16'b0;

    case (TX_MODE)
      // ---------------------------------------------------------
      // base
      // ---------------------------------------------------------
      P_M1T8:  s_pixel_a[7:0] = TX_PX_DATA[7:0];
      P_M1T10: s_pixel_a[9:0] = TX_PX_DATA[9:0];
      P_M1T12: s_pixel_a[11:0] = TX_PX_DATA[11:0];
      P_M1T14: s_pixel_a[13:0] = TX_PX_DATA[13:0];
      P_M1T16: s_pixel_a[15:0] = TX_PX_DATA[15:0];

      P_M2T8: begin  // tx_bytes = 2  
        s_pixel_a[7:0] = TX_PX_DATA[7:0];
        s_pixel_b[7:0] = TX_PX_DATA[15:8];
      end

      P_M2T10: begin  // tx_bytes = 4   
        s_pixel_a[9:0] = TX_PX_DATA[9:0];
        s_pixel_b[9:0] = TX_PX_DATA[25:16];
      end

      P_M2T12: begin  // tx_bytes = 4  
        s_pixel_a[11:0] = TX_PX_DATA[11:0];
        s_pixel_b[11:0] = TX_PX_DATA[27:16];
      end

      P_M3T8: begin  // rgb
        s_pixel_a[7:0] = TX_PX_DATA[7:0];
        s_pixel_b[7:0] = TX_PX_DATA[15:8];
        s_pixel_c[7:0] = TX_PX_DATA[23:16];
      end

      // ---------------------------------------------------------
      // medium  
      // ---------------------------------------------------------    
      P_M4T8: begin
        s_pixel_a[7:0] = TX_PX_DATA[7 : 0];
        s_pixel_b[7:0] = TX_PX_DATA[15:8];
        s_pixel_c[7:0] = TX_PX_DATA[23:16];
        s_pixel_d[7:0] = TX_PX_DATA[31:24];
      end

      P_M3T10: begin  // rgb
        s_pixel_a[9:0] = TX_PX_DATA[9:0];
        s_pixel_b[9:0] = TX_PX_DATA[25:16];
        s_pixel_c[9:0] = TX_PX_DATA[35:26];
      end

      P_M3T12: begin  // rgb    
        s_pixel_a[11:0] = TX_PX_DATA[11:0];
        s_pixel_b[11:0] = TX_PX_DATA[27:16];
        s_pixel_c[11:0] = TX_PX_DATA[43:32];
      end

      // ---------------------------------------------------------
      // full 
      // ---------------------------------------------------------            
      P_M8T8: begin
        s_pixel_a[7:0] = TX_PX_DATA[7:0];
        s_pixel_b[7:0] = TX_PX_DATA[15:8];
        s_pixel_c[7:0] = TX_PX_DATA[23:16];
        s_pixel_d[7:0] = TX_PX_DATA[31:24];
        s_pixel_e[7:0] = TX_PX_DATA[39:32];
        s_pixel_f[7:0] = TX_PX_DATA[47:40];
        s_pixel_g[7:0] = TX_PX_DATA[55:48];
        s_pixel_h[7:0] = TX_PX_DATA[63:56];
      end

      default: begin
        s_pixel_a = 16'b0;
        s_pixel_b = 16'b0;
        s_pixel_c = 16'b0;
        s_pixel_d = 16'b0;
        s_pixel_e = 16'b0;
        s_pixel_f = 16'b0;
        s_pixel_g = 16'b0;
        s_pixel_h = 16'b0;
        s_pixel_i = 16'b0;
        s_pixel_j = 16'b0;
      end
    endcase
  end

  // ---------------------------------------------------------------------
  // CL TX Data Generate
  // ---------------------------------------------------------------------
  always @(posedge TX_CLK) begin
    // ---------------------------------------------------------
    // base 
    // ---------------------------------------------------------
    if (TX_MODE == P_M1T8 || TX_MODE == P_M2T8 || TX_MODE == P_M3T8) begin
      r_data_gen_x[23]                                                          <= 1'b1;
      r_data_gen_x[24]                                                          <= TX_PX_LVAL;
      r_data_gen_x[25]                                                          <= TX_PX_FVAL;
      r_data_gen_x[26]                                                          <= TX_PX_LVAL;

      {r_data_gen_x[5], r_data_gen_x[27], r_data_gen_x[6], r_data_gen_x[4 : 0]} <= s_pixel_a[7:0];

      {r_data_gen_x[11:10], r_data_gen_x[14:12], r_data_gen_x[9 : 7]}           <= s_pixel_b[7:0];

      {r_data_gen_x[17:16], r_data_gen_x[22:18], r_data_gen_x[15]}              <= s_pixel_c[7:0];
    end

    if (TX_MODE == P_M1T10 || TX_MODE == P_M2T10 || TX_MODE == P_M1T12 || TX_MODE == P_M2T12) begin
      r_data_gen_x[23]                                                                                                 <= 1'b1;
      r_data_gen_x[24]                                                                                                 <= TX_PX_LVAL;
      r_data_gen_x[25]                                                                                                 <= TX_PX_FVAL;
      r_data_gen_x[26]                                                                                                 <= TX_PX_LVAL;

      {r_data_gen_x[12], r_data_gen_x[9 : 7], r_data_gen_x[5], r_data_gen_x[27], r_data_gen_x[6], r_data_gen_x[4 : 0]} <= s_pixel_a[11:0];

      {r_data_gen_x[11:10], r_data_gen_x[14:13], r_data_gen_x[17:16], r_data_gen_x[22:18], r_data_gen_x[15]}           <= s_pixel_b[11:0];
    end

    if (TX_MODE == P_M1T14 || TX_MODE == P_M1T16) begin
      r_data_gen_x[23]                                                                                                                         <= 1'b1;
      r_data_gen_x[24]                                                                                                                         <= TX_PX_LVAL;
      r_data_gen_x[25]                                                                                                                         <= TX_PX_FVAL;
      r_data_gen_x[26]                                                                                                                         <= TX_PX_LVAL;

      {r_data_gen_x[11:10], r_data_gen_x[14:12], r_data_gen_x[9 : 7], r_data_gen_x[5], r_data_gen_x[27], r_data_gen_x[6], r_data_gen_x[4 : 0]} <= s_pixel_a[15:0];
    end

    // ---------------------------------------------------------
    // medium   
    // ---------------------------------------------------------        
    if (TX_MODE == P_M4T8) begin
      r_data_gen_x[23]                                                          <= 1'b1;
      r_data_gen_x[24]                                                          <= TX_PX_LVAL;
      r_data_gen_x[25]                                                          <= TX_PX_FVAL;
      r_data_gen_x[26]                                                          <= TX_PX_LVAL;

      r_data_gen_y[23]                                                          <= 1'b1;
      r_data_gen_y[24]                                                          <= TX_PX_LVAL;
      r_data_gen_y[25]                                                          <= TX_PX_FVAL;
      r_data_gen_y[26]                                                          <= TX_PX_LVAL;

      {r_data_gen_x[5], r_data_gen_x[27], r_data_gen_x[6], r_data_gen_x[4 : 0]} <= s_pixel_a[7:0];

      {r_data_gen_x[11:10], r_data_gen_x[14:12], r_data_gen_x[9:7]}             <= s_pixel_b[7:0];

      {r_data_gen_x[17:16], r_data_gen_x[22:18], r_data_gen_x[15]}              <= s_pixel_c[7:0];

      {r_data_gen_y[5], r_data_gen_y[27], r_data_gen_y[6], r_data_gen_y[4 : 0]} <= s_pixel_d[7:0];
    end

    if (TX_MODE == P_M3T10 || TX_MODE == P_M3T12) begin
      r_data_gen_x[23]                                                                                                    <= 1'b1;
      r_data_gen_x[24]                                                                                                    <= TX_PX_LVAL;
      r_data_gen_x[25]                                                                                                    <= TX_PX_FVAL;
      r_data_gen_x[26]                                                                                                    <= TX_PX_LVAL;

      r_data_gen_y[23]                                                                                                    <= 1'b1;
      r_data_gen_y[24]                                                                                                    <= TX_PX_LVAL;
      r_data_gen_y[25]                                                                                                    <= TX_PX_FVAL;
      r_data_gen_y[26]                                                                                                    <= TX_PX_LVAL;

      {r_data_gen_x[12], r_data_gen_x[9 : 7], r_data_gen_x[5], r_data_gen_x[27], r_data_gen_x[6], r_data_gen_x[4 : 0]}    <= s_pixel_a[11:0];

      {r_data_gen_x[11:10], r_data_gen_x[14:13], r_data_gen_x[17:16], r_data_gen_x[22:18], r_data_gen_x[15]}              <= s_pixel_b[11:0];

      {r_data_gen_y[20:18], r_data_gen_y[15], r_data_gen_y[11:10], r_data_gen_y[14:12], r_data_gen_y[9 : 7]}              <= s_pixel_c[11:0];

      {r_data_gen_y[17:16], r_data_gen_y[22:21], r_data_gen_y[5], r_data_gen_y[27], r_data_gen_y[6], r_data_gen_y[4 : 0]} <= s_pixel_d[11:0];
    end

    // ---------------------------------------------------------
    // full  
    // ---------------------------------------------------------
    if (TX_MODE == P_M8T8) begin
      r_data_gen_x[23]                                                          <= 1'b1;
      r_data_gen_x[24]                                                          <= TX_PX_LVAL;
      r_data_gen_x[25]                                                          <= TX_PX_FVAL;
      r_data_gen_x[26]                                                          <= TX_PX_LVAL;

      r_data_gen_y[23]                                                          <= 1'b1;
      r_data_gen_y[24]                                                          <= TX_PX_LVAL;
      r_data_gen_y[25]                                                          <= TX_PX_FVAL;
      r_data_gen_y[26]                                                          <= TX_PX_LVAL;

      r_data_gen_z[23]                                                          <= 1'b1;
      r_data_gen_z[24]                                                          <= TX_PX_LVAL;
      r_data_gen_z[25]                                                          <= TX_PX_FVAL;
      r_data_gen_z[26]                                                          <= TX_PX_LVAL;

      {r_data_gen_x[5], r_data_gen_x[27], r_data_gen_x[6], r_data_gen_x[4 : 0]} <= s_pixel_a[7:0];

      {r_data_gen_x[11:10], r_data_gen_x[14:12], r_data_gen_x[9 : 7]}           <= s_pixel_b[7:0];

      {r_data_gen_x[17:16], r_data_gen_x[22:18], r_data_gen_x[15]}              <= s_pixel_c[7:0];

      {r_data_gen_y[5], r_data_gen_y[27], r_data_gen_y[6], r_data_gen_y[4 : 0]} <= s_pixel_d[7:0];

      {r_data_gen_y[11:10], r_data_gen_y[14:12], r_data_gen_y[9:7]}             <= s_pixel_e[7:0];

      {r_data_gen_y[17:16], r_data_gen_y[22:18], r_data_gen_y[15]}              <= s_pixel_f[7:0];

      {r_data_gen_z[5], r_data_gen_z[27], r_data_gen_z[6], r_data_gen_z[4 : 0]} <= s_pixel_g[7:0];

      {r_data_gen_z[11:10], r_data_gen_z[14:12], r_data_gen_z[9:7]}             <= s_pixel_h[7:0];
    end
  end

  // ---------------------------------------------------------------------
  // CL TX Remap
  // ---------------------------------------------------------------------
  // ---------------------------------------------------------
  // X Remap
  // ---------------------------------------------------------
  always @(posedge TX_CLK) begin
    {r_data_x_int[21:18], r_data_x_int[27], r_data_x_int[17:13], r_data_x_int[26:25], r_data_x_int[12:9], r_data_x_int[24:23], r_data_x_int[8 : 5], r_data_x_int[22], r_data_x_int[4 : 0]} <= r_data_gen_x;
  end

  always @(posedge TX_CLK) begin
    {   r_data_to_dev_x[21], 
            r_data_to_dev_x[22], 
            r_data_to_dev_x[23],
            r_data_to_dev_x[24],
            r_data_to_dev_x[25],
            r_data_to_dev_x[26],
            r_data_to_dev_x[27],
            r_data_to_dev_x[14],
            r_data_to_dev_x[15],
            r_data_to_dev_x[16],
            r_data_to_dev_x[17],
            r_data_to_dev_x[18],
            r_data_to_dev_x[19],
            r_data_to_dev_x[20],
            r_data_to_dev_x[7 ],
            r_data_to_dev_x[8 ],
            r_data_to_dev_x[9 ],
            r_data_to_dev_x[10],
            r_data_to_dev_x[11],
            r_data_to_dev_x[12],
            r_data_to_dev_x[13],
            r_data_to_dev_x[0 ],
            r_data_to_dev_x[1 ],
            r_data_to_dev_x[2 ],
            r_data_to_dev_x[3 ],
            r_data_to_dev_x[4 ],
            r_data_to_dev_x[5 ],
            r_data_to_dev_x[6 ]}    <= r_data_x_int ;
  end

  // ---------------------------------------------------------
  // Y Remap
  // ---------------------------------------------------------
  always @(posedge TX_CLK) begin
    {r_data_y_int[21:18], r_data_y_int[27], r_data_y_int[17:13], r_data_y_int[26:25], r_data_y_int[12:9], r_data_y_int[24:23], r_data_y_int[8 : 5], r_data_y_int[22], r_data_y_int[4 : 0]} <= r_data_gen_y;
  end

  always @(posedge TX_CLK) begin
    {   r_data_to_dev_y[21],
            r_data_to_dev_y[22],
            r_data_to_dev_y[23],
            r_data_to_dev_y[24],
            r_data_to_dev_y[25],
            r_data_to_dev_y[26],
            r_data_to_dev_y[27],
            r_data_to_dev_y[14],
            r_data_to_dev_y[15],
            r_data_to_dev_y[16],
            r_data_to_dev_y[17],
            r_data_to_dev_y[18],
            r_data_to_dev_y[19],
            r_data_to_dev_y[20],
            r_data_to_dev_y[7 ],
            r_data_to_dev_y[8 ],
            r_data_to_dev_y[9 ],
            r_data_to_dev_y[10],
            r_data_to_dev_y[11],
            r_data_to_dev_y[12],
            r_data_to_dev_y[13],
            r_data_to_dev_y[0 ],
            r_data_to_dev_y[1 ],
            r_data_to_dev_y[2 ],
            r_data_to_dev_y[3 ],
            r_data_to_dev_y[4 ],
            r_data_to_dev_y[5 ],
            r_data_to_dev_y[6 ]}    <= r_data_y_int ;
  end

  // ---------------------------------------------------------
  // Z Remap
  // ---------------------------------------------------------
  always @(posedge TX_CLK) begin
    {r_data_z_int[21:18], r_data_z_int[27], r_data_z_int[17:13], r_data_z_int[26:25], r_data_z_int[12:9], r_data_z_int[24:23], r_data_z_int[8 : 5], r_data_z_int[22], r_data_z_int[4 : 0]} <= r_data_gen_z;
  end

  always @(posedge TX_CLK) begin
    {   r_data_to_dev_z[21],
            r_data_to_dev_z[22],
            r_data_to_dev_z[23],
            r_data_to_dev_z[24],
            r_data_to_dev_z[25],
            r_data_to_dev_z[26],
            r_data_to_dev_z[27],
            r_data_to_dev_z[14],
            r_data_to_dev_z[15],
            r_data_to_dev_z[16],
            r_data_to_dev_z[17],
            r_data_to_dev_z[18],
            r_data_to_dev_z[19],
            r_data_to_dev_z[20],
            r_data_to_dev_z[7 ],
            r_data_to_dev_z[8 ],
            r_data_to_dev_z[9 ],
            r_data_to_dev_z[10],
            r_data_to_dev_z[11],
            r_data_to_dev_z[12],
            r_data_to_dev_z[13],
            r_data_to_dev_z[0 ],
            r_data_to_dev_z[1 ],
            r_data_to_dev_z[2 ],
            r_data_to_dev_z[3 ],
            r_data_to_dev_z[4 ],
            r_data_to_dev_z[5 ],
            r_data_to_dev_z[6 ]}    <= r_data_z_int ;
  end

  // ---------------------------------------------------------------------
  // Data Out To PHY
  // ---------------------------------------------------------------------
  always @(posedge TX_CLK) begin
    r_tx_data_x <= r_data_to_dev_x;
    r_tx_data_y <= r_data_to_dev_y;
    r_tx_data_z <= r_data_to_dev_z;
  end

  assign TX_X_DATA = r_tx_data_x;
  assign TX_Y_DATA = r_tx_data_y;
  assign TX_Z_DATA = r_tx_data_z;



endmodule
