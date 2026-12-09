from std.pathlib import Path
from std.os.path import dirname
from std.reflection import source_location


def main() raises -> None:
    
    var here = Path(dirname(source_location().file_name()))
    var input = open(here / "input.txt", mode="r").read()

    comptime waypoint_pattern = "roygbv"

    comptime transition_cost_map: Dict[String, Int] = {
    "r": 6, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5}

    comptime position_to_waypoint_map : Dict[Int, String] = {
        0: "r", 1: "o", 2: "y", 3: "g", 4: "b", 5: "v"
    }


    def part_1(input: String) raises -> None:

        
        var cost_map = materialize[transition_cost_map]()
        var position_map = materialize[position_to_waypoint_map]()

        var current_pos = "r"
        var current_cost: Int = 0


        for waypoint in input.strip():


            var transition_cost = cost_map[position_map[(cost_map[String(waypoint)] - cost_map[current_pos]) % 6]]
            current_pos = String(waypoint)
            current_cost += transition_cost
            print(t"transition cost: {transition_cost}")

        print(current_cost)


    def part_2(input: String) raises -> None:


        var cost_map = materialize[transition_cost_map]()
        var position_map = materialize[position_to_waypoint_map]()

        var waypoint_count = Dict[String, Int]()

        for waypoint in input.strip():
            
            waypoint_count[String(waypoint)] = waypoint_count.get(String(waypoint), 0) + 1

        
        var total_cost = 6 * waypoint_count.get("r",0)
        var current_pos = "r"

        var finished: String = "r"

        for waypoint in waypoint_pattern:
            if waypoint_count.get(waypoint, 0) == 0:
                finished += waypoint
    
        def get_transition_cost(from_waypoint: String) raises {ref}  -> List[Tuple[String, Int]]:

            var transition_costs = List[Tuple[String, Int]]()


            def by_value(a: Tuple[String, Int], b: Tuple[String, Int]) -> Bool:
                return a[1] > b[1]


            for to_waypoint in waypoint_pattern:
                var transition_cost = cost_map[position_map[(cost_map[String(to_waypoint)] - cost_map[from_waypoint]) % 6]]
                transition_costs.append((String(to_waypoint), transition_cost))

            sort(transition_costs, by_value)
            return transition_costs^
        
        while len(finished.codepoints()) < 6:

            var transition_costs = get_transition_cost(current_pos)
            for to_waypoint, transition_cost in transition_costs:
                if waypoint_count.get(to_waypoint, 0) > 0 and to_waypoint not in finished:
                    current_pos = to_waypoint
                    total_cost += transition_cost
                    total_cost += 6 * (waypoint_count.get(to_waypoint, 0) -1)
                    finished += to_waypoint
                    print(t"Finished: {finished}")
                    break


        print(total_cost)
        


    part_1(input)
    part_2(input)