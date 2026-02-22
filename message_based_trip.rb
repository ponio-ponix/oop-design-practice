# --- domain objects ---
class Bicycle
  attr_reader :name
  def initialize(name) = @name = name
end

class Mechanic
  def prepare_trip(trip_like)
    # "trip_like" は Trip である必要はない。bicycles に応答できればいい。
    trip_like.bicycles.each do |bike|
      prepare_bicycle(bike)
    end
  end

  private

  def prepare_bicycle(bike)
    clean_bicycle(bike)
    pump_tires(bike)
    check_chain(bike)
  end

  def clean_bicycle(bike)   = puts "clean: #{bike.name}"
  def pump_tires(bike)      = puts "pump:  #{bike.name}"
  def check_chain(bike)     = puts "chain: #{bike.name}"
end

# --- message-oriented OOP ---
class Trip
  def initialize(bicycles, preparer)
    @bicycles = bicycles
    @preparer = preparer
  end

  # Tripは「何を」だけ言う。手順は知らない。
  def prepare
    @preparer.prepare_trip(self) # self(this) を渡すのは、必要なら情報を取りに来い、という意味
  end

  # Tripのパブリックインターフェース：bicycles
  def bicycles
    @bicycles
  end
end

# --- run ---
bikes = [Bicycle.new("Road"), Bicycle.new("MTB")]
trip  = Trip.new(bikes, Mechanic.new)
trip.prepare