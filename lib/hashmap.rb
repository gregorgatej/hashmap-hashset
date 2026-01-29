class HashMap
  attr_accessor :capacity

  def initialize(load_factor=0.75, capacity=16)
    @load_factor = load_factor
    @capacity = capacity
    @size = 0
    @max_size = (@capacity * @load_factor).to_int
    @buckets = Array.new(@capacity) { [] }
  end

  def set(key, value)
    index = get_index(key)
    bucket = get_bucket(index)
    
    bucket.each do |pair|
      if pair[0] == key
        pair[1] = value
        return
      end
    end

    bucket << [key, value]
    set_size(@size += 1)
  end

  def get(key)
    index = get_index(key)
    bucket = get_bucket(index)

    return nil if bucket.empty?

    bucket.each do |pair|
      return pair[1] if pair[0] == key
    end

    nil
  end

  def has?(key)
    index = get_index(key)
    bucket = get_bucket(index)

    return false if bucket.empty?

    bucket.each do |pair|
      return true if pair[0] == key
    end

    false
  end

  def remove(key)
    index = get_index(key)
    bucket = get_bucket(index)

    return nil if bucket.empty?

    bucket.each do |pair|
      if pair[0] == key
        set_size(@size -= 1)
        return bucket.delete(pair)
      end
    end

    nil
  end

  def length
    @size
    # Convoluted way of achieving the same
    # count = 0

    # @buckets.each do |bucket|
    #   next if bucket.empty?
    #   count += bucket.length
    # end

    # count
  end

  def clear
    @buckets.each(&:clear)
    set_size(0)
  end

  def keys
    keys = []

    @buckets.each do |bucket|
      next if bucket.empty?
      bucket.each do |pair|
        keys << pair[0]
      end
    end

    keys
  end

  def values
    values = []

    @buckets.each do |bucket|
      next if bucket.empty?
      bucket.each do |pair|
        values << pair[1]
      end
    end

    values
  end

  def entries
    entries = []

    @buckets.each do |bucket|
      next if bucket.empty?
      bucket.each do |entry|
        entries << entry
      end
    end

    entries
  end

  private

  def set_size(new_size)
    @size = new_size
    check_size_limit
  end

  def check_size_limit
    if @size > @max_size
      old_entries = entries
      growth_factor = 2
      @capacity = @capacity * growth_factor
      @max_size = (@capacity * @load_factor).to_int
      @buckets = Array.new(@capacity) { [] }
      @size = 0
      old_entries.each { |entry| set(entry[0], entry[1]) }
    end
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = hash_code * prime_number + char.ord }

    hash_code
  end

  def get_index(key)
    hash_code = hash(key)
    
    hash_code % @capacity
  end

  def get_bucket(index)
    raise IndexError if index.negative? || index >= @buckets.length
    
    @buckets[index]
  end
end

