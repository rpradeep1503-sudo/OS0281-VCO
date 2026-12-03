gds = "vco_top_final.gds"
ly = RBA::Layout.new
ly.read(gds)
top = ly.top_cell
dbu = ly.dbu
puts "top: #{top.name}  dbu: #{dbu}"
rows = []
top.each_inst do |inst|
  bb = nil
  begin
    bb = inst.bbox
  rescue
    bb = inst.cell.bbox.transformed(inst.trans)
  end
  next if bb.nil?
  cx = (bb.left + bb.right) / 2.0 * dbu
  cy = (bb.bottom + bb.top) / 2.0 * dbu
  rows << [cy, cx, inst.cell.name,
           bb.left*dbu, bb.bottom*dbu, bb.right*dbu, bb.top*dbu]
end
rows.sort.each do |cy, cx, name, l, b, r, t|
  puts "  %-12s center=(%8.2f, %8.2f)  bbox=(%7.2f,%7.2f)-(%7.2f,%7.2f)" % [name, cx, cy, l, b, r, t]
end
