(* top *) module appliance_panel (
    (* iopad_external_pin *) input wire sw1,
    (* iopad_external_pin *) input wire sw2,
    (* iopad_external_pin *) input wire sw3,
    (* iopad_external_pin *) output wire led1,
    (* iopad_external_pin *) output wire led1_en,
    (* iopad_external_pin *) output wire led2,
    (* iopad_external_pin *) output wire led2_en,
    (* iopad_external_pin *) output wire led3,
    (* iopad_external_pin *) output wire led3_en
);
    assign {led1_en, led2_en, led3_en} = 3'b111;
    assign led1 = ~sw1;
    assign led2 = ~sw2;
    assign led3 = ~sw3;
endmodule
