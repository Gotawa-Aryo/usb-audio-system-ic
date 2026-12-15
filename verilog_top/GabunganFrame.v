module GabunganFrame(
    VSS, VDD,
    DAC_FB_IN_L, AUDIO_OUT_L,
    SYS_CLK_60M, SYS_CLK_60M_PD, SYS_CLK_60M_PU,
    RESET_N, RESET_N_PD, RESET_N_PU,
    USB_DP_PULL_SL, USB_DP_PULL_OUT, USB_DP_PULL_OE, USB_DP_PULL_IN, USB_DP_PULL_IE,
    USB_DP_PULL_CS, USB_DP_PULL_PU, USB_DP_PULL_PD, USB_DP_PULL_PDRV1, USB_DP_PULL_PDRV0,
    DAC_MOD_OUT_L_SL, DAC_MOD_OUT_L_OUT, DAC_MOD_OUT_L_OE, DAC_MOD_OUT_L_IN, DAC_MOD_OUT_L_IE,
    DAC_MOD_OUT_L_CS, DAC_MOD_OUT_L_PU, DAC_MOD_OUT_L_PD, DAC_MOD_OUT_L_PDRV1, DAC_MOD_OUT_L_PDRV0,
    USB_DP_SL, USB_DP_OUT, USB_DP_OE, USB_DP_IN, USB_DP_IE,
    USB_DP_CS, USB_DP_PU, USB_DP_PD, USB_DP_PDRV1, USB_DP_PDRV0,
    USB_DN_SL, USB_DN_OUT, USB_DN_OE, USB_DN_IN, USB_DN_IE,
    USB_DN_CS, USB_DN_PU, USB_DN_PD, USB_DN_PDRV1, USB_DN_PDRV0
);

    // Analog and power pin
    inout VSS;
    inout VDD;
    inout DAC_FB_IN_L;
    inout AUDIO_OUT_L;
    
    // Input pin
    input SYS_CLK_60M;
    output SYS_CLK_60M_PD;
    output SYS_CLK_60M_PU;
    input RESET_N;
    output RESET_N_PD;
    output RESET_N_PU;
    
    // Output pin
    output USB_DP_PULL_SL;
    output USB_DP_PULL_OUT;
    output USB_DP_PULL_OE;
    input USB_DP_PULL_IN;
    output USB_DP_PULL_IE;
    output USB_DP_PULL_CS;
    output USB_DP_PULL_PU;
    output USB_DP_PULL_PD;
    output USB_DP_PULL_PDRV1;
    output USB_DP_PULL_PDRV0;
    output DAC_MOD_OUT_L_SL;
    output DAC_MOD_OUT_L_OUT;
    output DAC_MOD_OUT_L_OE;
    input DAC_MOD_OUT_L_IN;
    output DAC_MOD_OUT_L_IE;
    output DAC_MOD_OUT_L_CS;
    output DAC_MOD_OUT_L_PU;
    output DAC_MOD_OUT_L_PD;
    output DAC_MOD_OUT_L_PDRV1;
    output DAC_MOD_OUT_L_PDRV0;
    
    // Bidirectional pin
    output USB_DP_SL;
    output USB_DP_OUT;
    output USB_DP_OE;
    input USB_DP_IN;
    output USB_DP_IE;
    output USB_DP_CS;
    output USB_DP_PU;
    output USB_DP_PD;
    output USB_DP_PDRV1;
    output USB_DP_PDRV0;
    output USB_DN_SL;
    output USB_DN_OUT;
    output USB_DN_OE;
    input USB_DN_IN;
    output USB_DN_IE;
    output USB_DN_CS;
    output USB_DN_PU;
    output USB_DN_PD;
    output USB_DN_PDRV1;
    output USB_DN_PDRV0;

    // Configuration pins
    assign SYS_CLK_60M_PD = 1'b1;
    assign SYS_CLK_60M_PU = 1'b0;
    assign RESET_N_PD = 1'b0;
    assign RESET_N_PU = 1'b1;
    assign USB_DP_PULL_SL = 1'b0;
    assign USB_DP_PULL_OE = 1'b1;
    assign USB_DP_PULL_IE = 1'b0;
    assign USB_DP_PULL_CS = 1'b1;
    assign USB_DP_PULL_PU = 1'b0;
    assign USB_DP_PULL_PD = 1'b1;
    assign USB_DP_PULL_PDRV1 = 1'b1;
    assign USB_DP_PULL_PDRV0 = 1'b1;
    assign DAC_MOD_OUT_L_SL = 1'b0;
    assign DAC_MOD_OUT_L_OE = 1'b1;
    assign DAC_MOD_OUT_L_IE = 1'b0;
    assign DAC_MOD_OUT_L_CS = 1'b1;
    assign DAC_MOD_OUT_L_PU = 1'b0;
    assign DAC_MOD_OUT_L_PD = 1'b1;
    assign DAC_MOD_OUT_L_PDRV1 = 1'b1;
    assign DAC_MOD_OUT_L_PDRV0 = 1'b1;
    wire OE;
    wire IE;
    assign USB_DP_SL = 1'b0;
    assign USB_DP_OE = OE;
    assign USB_DP_IE = IE;
    assign USB_DP_CS = 1'b1;
    assign USB_DP_PU = 1'b0;
    assign USB_DP_PD = 1'b1;
    assign USB_DP_PDRV1 = 1'b1;
    assign USB_DP_PDRV0 = 1'b1;
    assign USB_DN_SL = 1'b0;
    assign USB_DN_OE = OE;
    assign USB_DN_IE = IE;
    assign USB_DN_CS = 1'b1;
    assign USB_DN_PU = 1'b0;
    assign USB_DN_PD = 1'b1;
    assign USB_DN_PDRV1 = 1'b1;
    assign USB_DN_PDRV0 = 1'b1;
    
    // Bidirectional pad main connection
    wire USB_DP_PULL;
    assign USB_DP_PULL = USB_DP_PULL_IN;
    assign USB_DP_PULL_OUT = USB_DP_PULL;
    
    wire DAC_MOD_OUT_L;
    assign DAC_MOD_OUT_L = DAC_MOD_OUT_L_IN;
    assign DAC_MOD_OUT_L_OUT = DAC_MOD_OUT_L;
    
    wire USB_DP;
    assign USB_DP = USB_DP_IN;
    assign USB_DP_OUT = USB_DP;
    
    wire USB_DN;
    assign USB_DN = USB_DN_IN;
    assign USB_DN_OUT = USB_DN;
    

    // Instantiation
    SallenKey2 analog_top(
        .VIN(DAC_FB_IN_L),
        .VOUT(AUDIO_OUT_L),
        .VSS(VSS),
        .VDD(VDD)
    );

    ic_top_usb_audio digital_top(
        .RESET_N(RESET_N),
        .SYS_CLK_60M(SYS_CLK_60M),
        .USB_DN(USB_DN),
        .USB_DP(USB_DP),
        .USB_DP_PULL(USB_DP_PULL),
        .DAC_MOD_OUT_L(DAC_MOD_OUT_L),
        .USB_IE(IE),
        .USB_OE(OE),
        .VSS(VSS),
        .VDD(VDD)
    );

endmodule
