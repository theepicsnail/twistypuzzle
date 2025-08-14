import pyopencl as cl
import numpy as np
import struct
import requests
groups = {
    "tip3": [36,44,43],
    "tip4": [0,1,2,3],
    "triangles": [12,13,14,15,45,46],
    "trapazoids":[20,21,22,17,19,55,22,23,48,47,39,40,18,16],
    "corners": [
        27,32,25,
        26,33,24,
        30,34,28,
        51,52,56,
        31,35,29
    ],
    "edges": [
        4,5,
        6,7,
        54,50,
        53,49,
        37,41,
        38,42,
        9,11,
        8,10,
    ]
}


requests.post(url="http://localhost:8000/Select", json=groups["tip3"])
exit(0)

PERM_SIZE = 57
MAX_MOVES = 11
WORKER_STATE_SIZE = 32  # Total size of WorkerState struct


def get_ctx():
    gpu_devices = [d for p in cl.get_platforms()
                for d in p.get_devices(device_type=cl.device_type.GPU)]
    if not gpu_devices:
        raise RuntimeError("No GPU devices found.")
    return cl.Context(devices=gpu_devices)
def get_program(ctx):
    with open("gpu.cl", "r") as f:
        kernel_code = f.read()
    return cl.Program(ctx, kernel_code).build()



def run(inputs:list[list[int]], min_steps, max_steps):
    ctx = get_ctx()
    queue = cl.CommandQueue(ctx)
    program = get_program(ctx)

    input_np = np.array(inputs, dtype=np.uint8)
    num_workers = input_np.shape[0]
    input_buf = cl.Buffer(
        ctx,
        cl.mem_flags.READ_ONLY | cl.mem_flags.COPY_HOST_PTR,
        hostbuf=input_np.astype(np.uint8).flatten())

    output_buf = cl.Buffer(
        ctx,
        cl.mem_flags.WRITE_ONLY,
        size=num_workers * WORKER_STATE_SIZE)
    output_np = np.empty(num_workers * WORKER_STATE_SIZE, dtype=np.uint8)

    kernel = program.searchBestPermutation

    for steps in [0]:
        kernel.set_args(input_buf, output_buf, struct.pack("I", steps))
        cl.enqueue_nd_range_kernel(queue, kernel, (num_workers,), None)
        cl.enqueue_copy(queue, output_np, output_buf)
        queue.finish()

        on_outputs(steps, [output_np[n*WORKER_STATE_SIZE:(n+1)*WORKER_STATE_SIZE] for n in range(num_workers)])


seq = ""
struct_fmt = struct.Struct(f"i B {MAX_MOVES}s")  # Matches OpenCL struct layout
def on_outputs(steps, worker_outputs):
    global seq
    s= bytes(worker_outputs[0][:struct_fmt.size])
    # print(s)
    score, suffix, moves = struct_fmt.unpack(s)
    seq = "".join([["LU","LD","HU","HD","RU","RD"][i] for i in moves]) + ["", "L", "R", "H"][suffix]
    print(steps, score, suffix, moves, seq)
    

import time
a = time.time()
run([
    [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56]
    ], 0, 220)
print(MAX_MOVES, time.time()-a)




PERM_I = [
    0,  1,  2,  3,  4,  5,  6,  7,  8,  9,  10, 11, 12, 13, 14, 15, 16, 17, 18,
    19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37,
    38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56]
PERM_U = [
    0,  1,  2,  3,  4,  5,  6,  7,  53, 38, 49, 42, 12, 45, 14, 15, 47, 17, 40,
    19, 20, 21, 23, 55, 24, 25, 26, 27, 51, 34, 56, 30, 32, 33, 52, 28, 43, 8,
    54, 16, 48, 10, 50, 44, 36, 46, 13, 39, 18, 41, 11, 35, 29, 37, 9,  22, 31]
PERM_L = [
    1,  3,  0,  2,  7,  6,  9,  11, 4,  10, 5,  8,  13, 15, 12, 14, 19, 18, 23,
    21, 17, 22, 16, 20, 27, 29, 25, 31, 24, 30, 26, 28, 35, 32, 33, 34, 36, 37,
    38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56]

def apply(src, move):
    return [src[m] for m in move]
PERM_H = apply(PERM_L, PERM_L)
PERM_R = apply(PERM_H, PERM_L)
PERM_D = apply(PERM_U, PERM_U)



# http post nums to 
perm = PERM_I
for c in seq:
    match c:
        case 'L':
            perm = apply(perm, PERM_L)
        case 'U':
            perm = apply(perm, PERM_U)
        case 'R':
            perm = apply(perm, PERM_R)
        case 'D':
            perm = apply(perm, PERM_D)
        case 'H':
            perm = apply(perm, PERM_H)


perm = [i for i in perm if perm[i] != i]
import requests
requests.post(url="http://localhost:8000/Select", json=perm)