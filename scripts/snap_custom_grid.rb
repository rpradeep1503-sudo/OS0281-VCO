step = 5
src  = "OS0281_VCO_03122026_v0_presnap.gds"
dst  = "OS0281_VCO_03122026_v0.gds"

ly = RBA::Layout.new
ly.read(src)
c = ly.cell("OS0281")
raise "top cell OS0281 missing" if c.nil?

li = nil
ly.layer_indexes.each do |i|
  inf = ly.get_info(i)
  li = i if inf.layer == 8 && inf.datatype == 0
end
raise "layer 8/0 missing" if li.nil?

shapes = c.shapes(li)

def hull_points(pg)
  pts = []
  if pg.respond_to?(:each_point_hull)
    pg.each_point_hull { |p| pts << [p.x, p.y] }
  elsif pg.respond_to?(:num_points_hull) && pg.respond_to?(:point_hull)
    (0...pg.num_points_hull).each { |i| p = pg.point_hull(i); pts << [p.x, p.y] }
  else
    (0...pg.num_points).each { |i| p = pg.point(i); pts << [p.x, p.y] }
  end
  pts
end

def snap(v, step)
  ((v.to_f / step).round * step).to_i
end

targets = []
shapes.each do |s|
  if s.is_polygon?
    pg = s.polygon
    if pg.respond_to?(:holes) && pg.holes.to_i > 0
      raise "top 8/0 polygon has holes - stop and use region method"
    end
    pts = hull_points(pg)
    if pts.any? { |x, y| (x % step) != 0 || (y % step) != 0 }
      targets << [s, pts]
    end
  elsif s.is_box?
    b = s.box
    if [b.left, b.bottom, b.right, b.top].any? { |v| (v % step) != 0 }
      targets << [s, b]
    end
  end
end

puts "off-grid shapes on top 8/0: #{targets.size}"

targets.each do |s, data|
  if s.is_polygon?
    np = RBA::Polygon.new(data.map { |x, y| RBA::Point.new(snap(x, step), snap(y, step)) })
    before = data.select { |x, y| (x % step) != 0 || (y % step) != 0 }
    puts "  snapped polygon: off-grid verts #{before.inspect}"
    shapes.replace(s, np)
  else
    nb = RBA::Box.new(snap(data.left, step), snap(data.bottom, step),
                      snap(data.right, step), snap(data.top, step))
    puts "  snapped box: #{data.left},#{data.bottom} .. #{data.right},#{data.top}"
    shapes.replace(s, nb)
  end
end

ly.write(dst)
puts "wrote #{dst}"
