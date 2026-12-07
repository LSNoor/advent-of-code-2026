from std.pathlib import Path

def read_lines(path: String) raises -> List[String]:
    var lines = List[String]()
    for line in Path(path).read_text().strip().splitlines():
        lines.append(String(line))
    return lines^


def count_three[smallest: Bool= False](ref id_list: List[Int]) raises -> Tuple[Int, Int, Int]:

    var id_count_lut = Dict[Int, Int]()
       
    for id in id_list:
        if id in id_count_lut:
            id_count_lut[id] += 1
        else:
            id_count_lut[id] = 1

    var top_1: Optional[Int] = None
    var top_2: Optional[Int] = None
    var top_3: Optional[Int] = None

    
    def get_current_count(id: Int) {imm id_count_lut} -> Int:
        if smallest:
            return -id_count_lut.get(id, 0)
        else:
            return id_count_lut.get(id, 0)
        

    for itm in id_count_lut.items():
        var current_count = -itm.value if smallest else itm.value
        if top_1 is None or current_count > get_current_count(top_1.value()):
            top_3 = top_2
            top_2 = top_1
            top_1 = itm.key
        elif top_2 is None or current_count > get_current_count(top_2.value()):
            top_3 = top_2
            top_2 = itm.key
        elif top_3 is None or current_count > get_current_count(top_3.value()):
            top_3 = itm.key

    return top_1.value(), top_2.value(), top_3.value()

def main() raises -> None:
    
    var lines = read_lines("./day_1/input.txt")
    var id_list = List[Int]()
    for line in lines:
        id_list.append(Int(line))

    var top_1, top_2, top_3 = count_three(id_list)

    var btm_1, btm_2, btm_3 = count_three[smallest= True](id_list)

    

    print(top_1, top_2, top_3)
    print(top_1 * top_2 * top_3)

    print(btm_1, btm_2, btm_3)
    print(btm_1 * btm_2 * btm_3)
    return 