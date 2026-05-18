`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.05.2026 10:37:37
// Design Name: 
// Module Name: network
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


module network  (clk,reset,input_network,output_network,
                weights1,thresholds1,leaks1,refractory_periods1,
                weights2,thresholds2,leaks2,refractory_periods2,
                weights3,thresholds3,leaks3,refractory_periods3);
    
    
    parameter  LAYERS_NUM = 4, //fixing a total of 4 layers for network
                NUM_INPUTS = 4, //fixing input as 4 neuron layer
                HIDDEN_LAYER_1 = 8, //fixing hidden layer 1 to have 8 neurons
                HIDDEN_LAYER_2 = 4, //fixing hidden layer 2 to have 4 neurons
                OUTPUT_LAYER = 2,
                CONST_SIZE = 8; //fixing output layer to have 2 neurons
                
    input logic clk,reset;
    input logic [NUM_INPUTS-1:0] input_network;
    input logic [HIDDEN_LAYER_1-1:0][NUM_INPUTS-1:0][CONST_SIZE-1:0] weights1;
    input logic [HIDDEN_LAYER_2-1:0][HIDDEN_LAYER_1-1:0][CONST_SIZE-1:0] weights2;
    input logic [OUTPUT_LAYER-1:0][HIDDEN_LAYER_2-1:0][CONST_SIZE-1:0] weights3;
    input logic [HIDDEN_LAYER_1-1:0][CONST_SIZE-1:0] thresholds1,leaks1,refractory_periods1;
    input logic [HIDDEN_LAYER_2-1:0][CONST_SIZE-1:0] thresholds2,leaks2,refractory_periods2;
    input logic [OUTPUT_LAYER-1:0][CONST_SIZE-1:0] thresholds3,leaks3,refractory_periods3;
    
    output logic [OUTPUT_LAYER-1:0] output_network;
    
    //intermediate connections
    logic [HIDDEN_LAYER_1-1:0] output1;
    logic [HIDDEN_LAYER_2-1:0] output2;
    
    //layer 1
    layer #(.NUM_INPUTS(NUM_INPUTS),.NEURON_NUM(HIDDEN_LAYER_1),.CONST_SIZE(CONST_SIZE)) 
        layer1_inst (.clk(clk),.reset(reset),
        .input_spikes_layer(input_network),.output_spikes_layer(output1),
        .weights_layer(weights1),.refractory_periods_layer(refractory_periods1),
        .thresholds_layer(thresholds1),.leaks_layer(leaks1));
    
    //layer2
    layer #(.NUM_INPUTS(HIDDEN_LAYER_1),.NEURON_NUM(HIDDEN_LAYER_2),.CONST_SIZE(CONST_SIZE)) 
        layer2_inst (.clk(clk),.reset(reset),
        .input_spikes_layer(output1),.output_spikes_layer(output2),
        .weights_layer(weights2),.refractory_periods_layer(refractory_periods2),
        .thresholds_layer(thresholds2),.leaks_layer(leaks2));
    
    //layer 3
    layer #(.NUM_INPUTS(HIDDEN_LAYER_2),.NEURON_NUM(OUTPUT_LAYER),.CONST_SIZE(CONST_SIZE)) 
        layer3_inst (.clk(clk),.reset(reset),
        .input_spikes_layer(output2),.output_spikes_layer(output_network),
        .weights_layer(weights3),.refractory_periods_layer(refractory_periods3),
        .thresholds_layer(thresholds3),.leaks_layer(leaks3));
    
    
endmodule
