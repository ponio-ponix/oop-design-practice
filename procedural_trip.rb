# --- domain objects ---
class Bicycle
  attr_reader :name
  def initialize(name) = @name = name
end

class Mechanic
  def clean_bicycle(bike)   = puts "clean: #{bike.name}"
  def pump_tires(bike)      = puts "pump:  #{bike.name}"
  def check_chain(bike)     = puts "chain: #{bike.name}"
end

# --- procedural-ish "OOP" ---
class Trip
  def initialize(bicycles, mechanic)
    @bicycles = bicycles
    @mechanic = mechanic
  end

  # Tripが手順を知っている（これが手続き型っぽさ）
  def prepare
    @bicycles.each do |bike|
      @mechanic.clean_bicycle(bike)
      @mechanic.pump_tires(bike)
      @mechanic.check_chain(bike)
    end
  end
end

# --- run ---
bikes = [Bicycle.new("Road"), Bicycle.new("MTB")]
trip  = Trip.new(bikes, Mechanic.new)
trip.prepare