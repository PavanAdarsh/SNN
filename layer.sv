`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.05.2026 09:37:46
// Design Name: 
// Module Name: layer
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module layer #(parameter NUM_INPUTS=4, NEURON_NUM=4, CONST_SIZE=8)
        (clk,reset,input_spikes_layer,output_spikes_layer,weights_layer,
        refractory_periods_layer,thresholds_layer,leaks_layer);
        
        input logic clk,reset;
        input logic [NUM_INPUTS-1:0] input_spikes_layer; //same inputs fed to all neurons
        input logic [NEURON_NUM-1:0][NUM_INPUTS-1:0][CONST_SIZE-1:0] weights_layer; //for each neuron, for each input, const size
        input logic [NEURON_NUM-1:0][CONST_SIZE-1:0] //for each neuron, const size
                    refractory_periods_layer,thresholds_layer,leaks_layer;
        
        output logic [NEURON_NUM-1:0] output_spikes_layer; //one per neuron
        
        genvar i;
        generate // to generate NEURON_NUM copies of neurons for one layer
            for(i=0;i<NEURON_NUM;i=i+1) begin : neuron_array
                lif_neuron #(.NUM_INPUTS(NUM_INPUTS),.CONST_SIZE(CONST_SIZE)) 
                neuron_inst (.clk(clk),.reset(reset),.input_spike(input_spikes_layer),
                            .neuron_weights(weights_layer[i]),
                            .output_spike(output_spikes_layer[i]),
                            .refractory_period(refractory_periods_layer[i]),
                            .threshold(thresholds_layer[i]),.leak(leaks_layer[i]));
            end
        endgenerate
        
endmodule
