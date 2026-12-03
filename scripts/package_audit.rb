orig = "vco_top_final.gds"
pkg  = "OS0281_VCO_03122026_v0.gds"

def load(path)
  ly = RBA::Layout.new
  ly.read(path)
  ly
end

def regions(ly, top)
  h = {}
  ly.layer_indexes.each do |li|
    inf = ly.get_info(li)
    h["#{inf.layer}/#{inf.datatype}"] = RBA::Region.new(top.begin_shapes_rec(li))
  end
  h
end

ly1 = load(orig)
ly2 = load(pkg)
t1 = ly1.top_cell
t2 = ly2.top_cell
puts "orig top : #{t1.name}"
puts "pkg  top : #{t2.name}"
puts "orig bbox: %.3f,%.3f .. %.3f,%.3f" % [t1.bbox.left*ly1.dbu, t1.bbox.bottom*ly1.dbu, t1.bbox.right*ly1.dbu, t1.bbox.top*ly1.dbu]
puts "pkg  bbox: %.3f,%.3f .. %.3f,%.3f" % [t2.bbox.left*ly2.dbu, t2.bbox.bottom*ly2.dbu, t2.bbox.right*ly2.dbu, t2.bbox.top*ly2.dbu]

r1 = regions(ly1, t1)
r2 = regions(ly2, t2)
keys = (r1.keys | r2.keys).sort_by { |k| k.split("/").map(&:to_i) }
diffs = 0
keys.each do |k|
  a = r1[k] || RBA::Region.new
  b = r2[k] || RBA::Region.new
  x = a.xor(b)
  unless x.is_empty?
    diffs += 1
    puts "GEOMETRY DIFF #{k}: xor area=#{x.area}"
  end
end
puts(diffs == 0 ? "geometry: IDENTICAL on all layers" : "geometry: #{diffs} layer(s) differ")

puts
names = []
ly2.each_cell { |c| names << c.name }
puts "pkg cells: #{names.sort.join(', ')}"

[["OS0281_MARK", "marking"], ["OS_SCL_logo", "logo"]].each do |cn, label|
  c = ly2.cell(cn)
  if c.nil?
    puts "#{label}: cell #{cn} MISSING"
    next
  end
  bb = c.bbox
  if bb.empty?
    puts "#{label}: #{cn} EMPTY"
    next
  end
  used = []
  ly2.layer_indexes.each do |li|
    reg = RBA::Region.new(c.begin_shapes_rec(li))
    next if reg.is_empty?
    inf = ly2.get_info(li)
    used << "#{inf.layer}/#{inf.datatype}"
  end
  puts "#{label}: #{cn} bbox=(%.2f,%.2f)-(%.2f,%.2f) layers=[%s]" %
       [bb.left*ly2.dbu, bb.bottom*ly2.dbu, bb.right*ly2.dbu, bb.top*ly2.dbu, used.join(', ')]
end

puts
li11 = nil
ly2.layer_indexes.each do |i|
  inf = ly2.get_info(i)
  li11 = i if inf.layer == 11 && inf.datatype == 0
end
std = [
  [284.75, 129.35, "PAD1"], [634.75, 129.35, "PAD2"],
  [870.65, 518.30, "VSS"],  [634.75, 870.65, "PAD3"],
  [284.75, 870.65, "PAD4"], [129.35, 518.30, "VDD"]
]
targets = ["AIPAD00", "IPAD00", "OPAD04", "PVDD01", "PVSS01"]
t2.each_inst do |inst|
  next unless targets.include?(inst.cell.name)
  reg = RBA::Region.new(inst.cell.begin_shapes_rec(li11))
  next if reg.is_empty?
  bb = reg.bbox.transformed(inst.trans)
  cx = (bb.left + bb.right) / 2.0 * ly2.dbu
  cy = (bb.bottom + bb.top) / 2.0 * ly2.dbu
  w = (bb.right - bb.left) * ly2.dbu
  h = (bb.top - bb.bottom) * ly2.dbu
  near = std.min_by { |x, y, n| (x - cx)**2 + (y - cy)**2 }
  d = Math.sqrt((near[0] - cx)**2 + (near[1] - cy)**2)
  puts "%-9s opening=(%8.2f,%8.2f) size=%6.2f x %6.2f nearest=%-4s dist=%.2f" %
       [inst.cell.name, cx, cy, w, h, near[2], d]
end
