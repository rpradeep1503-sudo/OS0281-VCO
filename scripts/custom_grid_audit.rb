gds = "OS0281_VCO_03122026_v0.gds"
ly = RBA::Layout.new
ly.read(gds)
step = 5
custom = ["OS0281", "vco_core"]

def polygon_points(pg)
  pts = []
  if pg.respond_to?(:each_point_hull)
    pg.each_point_hull { |p| pts << [p.x, p.y] }
  elsif pg.respond_to?(:point_hull) && pg.respond_to?(:num_points_hull)
    (0...pg.num_points_hull).each { |i| p = pg.point_hull(i); pts << [p.x, p.y] }
  elsif pg.respond_to?(:point) && pg.respond_to?(:num_points)
    (0...pg.num_points).each { |i| p = pg.point(i); pts << [p.x, p.y] }
  else
    b = pg.bbox
    pts << [b.left, b.bottom] << [b.right, b.top]
  end
  pts
end

custom.each do |cn|
  c = ly.cell(cn)
  if c.nil?
    puts "#{cn}: cell missing"
    next
  end
  found = 0
  ly.layer_indexes.each do |li|
    inf = ly.get_info(li)
    idx = 0
    c.shapes(li).each do |s|
      kind = "?"
      pts = []
      if s.is_box?
        kind = "box"
        b = s.box
        pts = [[b.left, b.bottom], [b.right, b.top]]
      elsif s.is_polygon?
        kind = "poly"
        pts = polygon_points(s.polygon)
      elsif s.is_path?
        kind = "path"
        b = s.bbox
        pts = [[b.left, b.bottom], [b.right, b.top]]
      end
      off = pts.select { |x, y| (x % step) != 0 || (y % step) != 0 }
      unless off.empty?
        found += off.size
        bb = s.bbox
        puts "#{cn} #{inf.layer}/#{inf.datatype} #{kind} shape##{idx} off=#{off.inspect}"
        puts "    bbox=#{bb.left},#{bb.bottom} .. #{bb.right},#{bb.top} dbu (%.3f,%.3f .. %.3f,%.3f um)" %
             [bb.left*ly.dbu, bb.bottom*ly.dbu, bb.right*ly.dbu, bb.top*ly.dbu]
      end
      idx += 1
    end
  end
  puts "#{cn}: off-grid points = #{found}"
  puts
end
