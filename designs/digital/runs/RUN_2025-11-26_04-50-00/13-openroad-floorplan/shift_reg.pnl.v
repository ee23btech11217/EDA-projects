module shift_reg (D_in,
    clk,
    nreset,
    sr_out);
 input D_in;
 input clk;
 input nreset;
 output sr_out;

 wire \sr_reg[0] ;
 wire \sr_reg[10] ;
 wire \sr_reg[11] ;
 wire \sr_reg[12] ;
 wire \sr_reg[13] ;
 wire \sr_reg[14] ;
 wire \sr_reg[15] ;
 wire \sr_reg[16] ;
 wire \sr_reg[17] ;
 wire \sr_reg[18] ;
 wire \sr_reg[19] ;
 wire \sr_reg[1] ;
 wire \sr_reg[20] ;
 wire \sr_reg[21] ;
 wire \sr_reg[22] ;
 wire \sr_reg[2] ;
 wire \sr_reg[3] ;
 wire \sr_reg[4] ;
 wire \sr_reg[5] ;
 wire \sr_reg[6] ;
 wire \sr_reg[7] ;
 wire \sr_reg[8] ;
 wire \sr_reg[9] ;
 wire VPWR;
 wire VGND;

 sky130_fd_sc_hd__dfrtp_2 _00_ (.CLK(clk),
    .D(\sr_reg[14] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[15] ));
 sky130_fd_sc_hd__dfrtp_2 _01_ (.CLK(clk),
    .D(\sr_reg[15] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[16] ));
 sky130_fd_sc_hd__dfrtp_2 _02_ (.CLK(clk),
    .D(\sr_reg[16] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[17] ));
 sky130_fd_sc_hd__dfrtp_2 _03_ (.CLK(clk),
    .D(\sr_reg[17] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[18] ));
 sky130_fd_sc_hd__dfrtp_2 _04_ (.CLK(clk),
    .D(\sr_reg[18] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[19] ));
 sky130_fd_sc_hd__dfrtp_2 _05_ (.CLK(clk),
    .D(\sr_reg[19] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[20] ));
 sky130_fd_sc_hd__dfrtp_2 _06_ (.CLK(clk),
    .D(\sr_reg[20] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[21] ));
 sky130_fd_sc_hd__dfrtp_2 _07_ (.CLK(clk),
    .D(\sr_reg[21] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[22] ));
 sky130_fd_sc_hd__dfrtp_2 _08_ (.CLK(clk),
    .D(\sr_reg[22] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(sr_out));
 sky130_fd_sc_hd__dfrtp_2 _09_ (.CLK(clk),
    .D(D_in),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _10_ (.CLK(clk),
    .D(\sr_reg[0] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _11_ (.CLK(clk),
    .D(\sr_reg[1] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[2] ));
 sky130_fd_sc_hd__dfrtp_2 _12_ (.CLK(clk),
    .D(\sr_reg[2] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[3] ));
 sky130_fd_sc_hd__dfrtp_2 _13_ (.CLK(clk),
    .D(\sr_reg[3] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[4] ));
 sky130_fd_sc_hd__dfrtp_2 _14_ (.CLK(clk),
    .D(\sr_reg[4] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[5] ));
 sky130_fd_sc_hd__dfrtp_2 _15_ (.CLK(clk),
    .D(\sr_reg[5] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[6] ));
 sky130_fd_sc_hd__dfrtp_2 _16_ (.CLK(clk),
    .D(\sr_reg[6] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[7] ));
 sky130_fd_sc_hd__dfrtp_2 _17_ (.CLK(clk),
    .D(\sr_reg[7] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[8] ));
 sky130_fd_sc_hd__dfrtp_2 _18_ (.CLK(clk),
    .D(\sr_reg[8] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[9] ));
 sky130_fd_sc_hd__dfrtp_2 _19_ (.CLK(clk),
    .D(\sr_reg[9] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[10] ));
 sky130_fd_sc_hd__dfrtp_2 _20_ (.CLK(clk),
    .D(\sr_reg[10] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[11] ));
 sky130_fd_sc_hd__dfrtp_2 _21_ (.CLK(clk),
    .D(\sr_reg[11] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[12] ));
 sky130_fd_sc_hd__dfrtp_2 _22_ (.CLK(clk),
    .D(\sr_reg[12] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[13] ));
 sky130_fd_sc_hd__dfrtp_2 _23_ (.CLK(clk),
    .D(\sr_reg[13] ),
    .RESET_B(nreset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\sr_reg[14] ));
endmodule
