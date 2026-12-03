gds = "OS0281_VCO_03122026_v0.gds"
ly = RBA::Layout.new
ly.read(gds)
top = ly.top_cell

mark = nil
logo = nil
top.each_inst do |inst|
  mark = inst if inst.cell.name == "OS0281_MARK"
  logo = inst if inst.cell.name == "OS_SCL_logo"
end
raise "marking instance not found" if mark.nil?
raise "logo instance not found" if logo.nil?

def placed(inst, li)
  r = RBA::Region.new(inst.cell.begin_shapes_rec(li))
  if r.respond_to?(:transform)
    r.transform(inst.trans)
  elsif r.respond_to?(:transformed)
    r = r.transformed(inst.trans)
  end
  r
end

total = 0
ly.layer_indexes.each do |li|
  inf = ly.get_info(li)
  rm = placed(mark, li)
  rl = placed(logo, li)
  next if rm.is_empty? || rl.is_empty?
  inter = rm & rl
  next if inter.is_empty?
  a = inter.area
  total += a
  printf("overlap %d/%d : area=%d dbu2 = %.4f um2\n",
         inf.layer, inf.datatype, a, a * ly.dbu * ly.dbu)
end
printf("TOTAL overlap area = %d dbu2 = %.4f um2\n", total, total * ly.dbu * ly.dbu)
