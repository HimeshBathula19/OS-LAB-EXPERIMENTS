# Process ID, Arrival Time, Burst Time, Priority
processes = [
    ["P1", 0, 5, 2],
    ["P2", 1, 3, 3],
    ["P3", 2, 8, 1],
    ["P4", 3, 6, 4]
]

def fcfs():
    time = 0
    completion = {}
    for p in sorted(processes, key=lambda p: p[1]):
        time = max(time, p[1]) + p[2]
        completion[p[0]] = time
    display("FCFS", completion)

def display(name, completion):
    print("\n" + name)
    print("PID\tAT\tBT\tPR\tCT\tWT\tTAT")
    total_wt = 0
    total_tat = 0
    for pid, at, bt, pr in processes:
        ct = completion[pid]
        tat = ct - at
        wt = tat - bt
        total_wt += wt
        total_tat += tat
        print(pid, at, bt, pr, ct, wt, tat, sep="\t")
    n = len(processes)
    print("Average WT:", total_wt / n)
    print("Average TAT:", total_tat / n)

fcfs()
