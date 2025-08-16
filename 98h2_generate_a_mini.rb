# 98h2_generate_a_mini.rb

require 'rubygems'
require 'bundler/setup'
require 'mllib'

class MiniAnalyzer
  def initialize(model_path)
    @model = Mllib::Model.load(model_path)
  end

  def analyze
    puts "Model Summary:"
    puts "-------------"
    puts "Model Type: #{@model.class}"
    puts "Input Shape: #{@model.input_shape}"
    puts "Output Shape: #{@model.output_shape}"
    puts "Number of Parameters: #{@model.params.size}"
    puts "Model Complexity: #{model_complexity}"
    puts
    puts "Layer Summary:"
    puts "-------------"
    @model.layers.each_with_index do |layer, i|
      puts "Layer #{i}: #{layer.class} - #{layer.input_shape} -> #{layer.output_shape}"
    end
  end

  private

  def model_complexity
    complexity = 0
    @model.params.each do |param|
      complexity += param.flatten.size
    end
    complexity
  end
end

# Example usage:
analyzer = MiniAnalyzer.new('path/to/model')
analyzer.analyze