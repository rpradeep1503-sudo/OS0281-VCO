src = "OS0281_VCO_03122026_v0.gds"
ly = RBA::Layout.new
ly.read(src)

top  = ly.cell("OS0281")
mark = ly.cell("OS0281_MARK")
raise "top cell OS0281 missing" if top.nil?
raise "marking cell OS0281_MARK missing" if mark.nil?

inst = nil
top.each_inst { |i| inst = i if i.cell.name == "OS0281_MARK" }
raise "marking instance missing" if inst.nil?

puts "old instance: #{inst}"

new_t = RBA::Trans.new(1, false, 150000, 130000)

if inst.respond_to?(:trans=)
  inst.trans = new_t
  puts "moved via inst.trans="
else
  top.erase(inst)
  top.insert(RBA::CellInstArray.new(mark.cell_index, new_t))
  puts "moved via erase + insert"
end

ly.write(src)
puts "wrote #{src}"
