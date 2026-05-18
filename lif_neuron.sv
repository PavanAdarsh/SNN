`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.05.2026 15:59:57
// Design Name: 
// Module Name: lif_neuron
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


module lif_neuron #(parameter NUM_INPUTS = 4, CONST_SIZE = 8) //ONE SINGLE NEURON
            (input_spike,neuron_weights,output_spike,
            refractory_period,threshold,leak,
            clk,reset);
            
        input logic clk,reset;
        input logic [NUM_INPUTS-1:0] input_spike;
        input logic [CONST_SIZE-1:0] threshold,leak,refractory_period;
        input logic [NUM_INPUTS-1:0][CONST_SIZE-1:0] neuron_weights;
        output logic output_spike; 
        
        //parameter INTEGRATE = 0, REFRACTORY = 1;
        logic [CONST_SIZE-1:0] membrane,next_membrane; //membrane potential, local to neuron
        logic [CONST_SIZE-1:0] sum; //should be made WIDER!
        logic [CONST_SIZE-1:0] refractory_time,next_refractory_time;
        logic next_output_spike;
        //logic state,next_state;
        
        typedef enum logic { 
            INTEGRATE,
            REFRACTORY //auto incrementing, INTEGRATE = 0; REFRACTORY = 1
        } state_t;
        state_t state,next_state; 
        
        //weighted sum computation for neuron, purely combinational
        always_comb begin
            sum = 0;
            for(int i=0;i<$size(neuron_weights);i++) begin
                sum = sum + input_spike[i]*neuron_weights[i];
            end
        end
        
        //combinational FSM for neuron physics implementation
        always_comb begin
            //initialization
            next_output_spike = 0; next_state = INTEGRATE; 
            next_membrane = membrane; next_refractory_time = refractory_time;
            case(state)
                INTEGRATE:  if(membrane + sum >= threshold) begin //fire (immediately on spike arrival)
                                next_output_spike = 1;
                                next_state = REFRACTORY;
                                next_membrane = 0; 
                                next_refractory_time = 0; end
                            else if((membrane + sum)>=leak)  //leak and integrate 
                                next_membrane = membrane + sum - leak;
                            else //preventing underflow
                                next_membrane = 0;
                REFRACTORY: if(refractory_time >= refractory_period) begin //completed refractive period
                                next_state = INTEGRATE;
                                next_refractory_time = 0; end
                            else begin //during refractive period
                                next_refractory_time = refractory_time + 1;
                                next_state = REFRACTORY; 
                                next_membrane = 0; end
            endcase
        end
        
        //sequential block for assigning FSM changes
        always_ff @(posedge clk) begin
            if(reset) begin
                state <= INTEGRATE;
                membrane <= 0;
                refractory_time <= 0;
                output_spike <= 0; end
            else begin
                state <= next_state;
                membrane <= next_membrane;
                refractory_time <= next_refractory_time;
                output_spike <= next_output_spike; end
        end
        
endmodule
