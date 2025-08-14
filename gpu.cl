#define PERM_SIZE 57
#define MAX_MOVES 11

typedef uchar Permutation[PERM_SIZE];
typedef struct __attribute__((aligned(32))) {
  int score;
  uchar suffix;
  uchar moves[MAX_MOVES];
} BestRecord;

__constant Permutation PERM_I = {
    0,  1,  2,  3,  4,  5,  6,  7,  8,  9,  10, 11, 12, 13, 14, 15, 16, 17, 18,
    19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37,
    38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56};

__constant Permutation PERM_D = {
    0,  1,  2,  3,  4,  5,  6,  7,  37, 54, 41, 50, 12, 46, 14, 15, 39, 17, 48,
    19, 20, 21, 55, 22, 24, 25, 26, 27, 35, 52, 31, 56, 32, 33, 29, 51, 44, 53,
    9,  47, 18, 49, 11, 36, 43, 13, 45, 16, 40, 10, 42, 28, 34, 8,  38, 23, 30};
__constant Permutation PERM_U = {
    0,  1,  2,  3,  4,  5,  6,  7,  53, 38, 49, 42, 12, 45, 14, 15, 47, 17, 40,
    19, 20, 21, 23, 55, 24, 25, 26, 27, 51, 34, 56, 30, 32, 33, 52, 28, 43, 8,
    54, 16, 48, 10, 50, 44, 36, 46, 13, 39, 18, 41, 11, 35, 29, 37, 9,  22, 31};
__constant Permutation PERM_L = {
    1,  3,  0,  2,  7,  6,  9,  11, 4,  10, 5,  8,  13, 15, 12, 14, 19, 18, 23,
    21, 17, 22, 16, 20, 27, 29, 25, 31, 24, 30, 26, 28, 35, 32, 33, 34, 36, 37,
    38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56};
__constant Permutation PERM_R = {
    2,  0,  3,  1,  8,  10, 5,  4,  11, 6,  9,  7,  14, 12, 15, 13, 22, 20, 17,
    16, 23, 19, 21, 18, 28, 26, 30, 24, 31, 25, 29, 27, 33, 34, 35, 32, 36, 37,
    38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56};
__constant Permutation PERM_H = {
    3,  2,  1,  0,  11, 9,  10, 8,  7,  5,  6,  4,  15, 14, 13, 12, 21, 23, 20,
    22, 18, 16, 19, 17, 31, 30, 29, 28, 27, 26, 25, 24, 34, 35, 32, 33, 36, 37,
    38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56};

__constant Permutation PERM_LU = {
    1,  3,  0,  2,  7,  6,  9,  11, 53, 38, 49, 42, 13, 45, 12, 14, 47, 18, 40,
    21, 17, 22, 20, 55, 27, 29, 25, 31, 51, 33, 56, 26, 35, 32, 52, 24, 43, 4,
    54, 19, 48, 5,  50, 44, 36, 46, 15, 39, 23, 41, 8,  34, 30, 37, 10, 16, 28};
__constant Permutation PERM_LD = {
    1,  3,  0,  2,  7,  6,  9,  11, 37, 54, 41, 50, 13, 46, 12, 14, 39, 18, 48,
    21, 17, 22, 55, 16, 27, 29, 25, 31, 34, 52, 28, 56, 35, 32, 30, 51, 44, 53,
    10, 47, 23, 49, 8,  36, 43, 15, 45, 19, 40, 5,  42, 24, 33, 4,  38, 20, 26};
__constant Permutation PERM_HU = {
    3,  2,  1,  0,  11, 9,  10, 8,  53, 38, 49, 42, 15, 45, 13, 12, 47, 23, 40,
    22, 18, 16, 17, 55, 31, 30, 29, 28, 51, 32, 56, 25, 34, 35, 52, 27, 43, 7,
    54, 21, 48, 6,  50, 44, 36, 46, 14, 39, 20, 41, 4,  33, 26, 37, 5,  19, 24};
__constant Permutation PERM_HD = {
    3,  2,  1,  0,  11, 9,  10, 8,  37, 54, 41, 50, 15, 46, 13, 12, 39, 23, 48,
    22, 18, 16, 55, 19, 31, 30, 29, 28, 33, 52, 24, 56, 34, 35, 26, 51, 44, 53,
    5,  47, 20, 49, 4,  36, 43, 14, 45, 21, 40, 6,  42, 27, 32, 7,  38, 17, 25};
__constant Permutation PERM_RU = {
    2,  0,  3,  1,  8,  10, 5,  4,  53, 38, 49, 42, 14, 45, 15, 13, 47, 20, 40,
    16, 23, 19, 18, 55, 28, 26, 30, 24, 51, 35, 56, 29, 33, 34, 52, 31, 43, 11,
    54, 22, 48, 9,  50, 44, 36, 46, 12, 39, 17, 41, 7,  32, 25, 37, 6,  21, 27};
__constant Permutation PERM_RD = {
    2,  0,  3,  1,  8,  10, 5,  4,  37, 54, 41, 50, 14, 46, 15, 13, 39, 20, 48,
    16, 23, 19, 55, 21, 28, 26, 30, 24, 32, 52, 27, 56, 33, 34, 25, 51, 44, 53,
    6,  47, 17, 49, 7,  36, 43, 12, 45, 22, 40, 9,  42, 31, 35, 11, 38, 18, 29};

__constant Permutation PERM_UL = {
    1,  3,  0,  2,  7,  6,  38, 42, 4,  49, 5,  53, 45, 15, 12, 14, 19, 40, 55,
    21, 17, 23, 47, 20, 27, 34, 25, 30, 24, 56, 26, 51, 28, 32, 33, 52, 43, 8,
    54, 16, 48, 10, 50, 44, 36, 46, 13, 39, 18, 41, 11, 35, 29, 37, 9,  22, 31};
__constant Permutation PERM_DL = {
    1,  3,  0,  2,  7,  6,  54, 50, 4,  41, 5,  37, 46, 15, 12, 14, 19, 48, 22,
    21, 17, 55, 39, 20, 27, 52, 25, 56, 24, 31, 26, 35, 51, 32, 33, 29, 44, 53,
    9,  47, 18, 49, 11, 36, 43, 13, 45, 16, 40, 10, 42, 28, 34, 8,  38, 23, 30};
__constant Permutation PERM_UH = {
    3,  2,  1,  0,  42, 38, 49, 53, 7,  5,  6,  4,  15, 14, 45, 12, 21, 55, 20,
    23, 40, 47, 19, 17, 30, 56, 34, 51, 27, 26, 25, 24, 52, 28, 32, 33, 43, 8,
    54, 16, 48, 10, 50, 44, 36, 46, 13, 39, 18, 41, 11, 35, 29, 37, 9,  22, 31};
__constant Permutation PERM_DH = {
    3,  2,  1,  0,  50, 54, 41, 37, 7,  5,  6,  4,  15, 14, 46, 12, 21, 22, 20,
    55, 48, 39, 19, 17, 56, 31, 52, 35, 27, 26, 25, 24, 29, 51, 32, 33, 44, 53,
    9,  47, 18, 49, 11, 36, 43, 13, 45, 16, 40, 10, 42, 28, 34, 8,  38, 23, 30};
__constant Permutation PERM_UR = {
    2,  0,  3,  1,  53, 49, 5,  4,  42, 6,  38, 7,  14, 12, 15, 45, 23, 20, 17,
    47, 55, 19, 21, 40, 51, 26, 56, 24, 30, 25, 34, 27, 33, 52, 28, 32, 43, 8,
    54, 16, 48, 10, 50, 44, 36, 46, 13, 39, 18, 41, 11, 35, 29, 37, 9,  22, 31};
__constant Permutation PERM_DR = {
    2,  0,  3,  1,  37, 41, 5,  4,  50, 6,  54, 7,  14, 12, 15, 46, 55, 20, 17,
    39, 22, 19, 21, 48, 35, 26, 31, 24, 56, 25, 52, 27, 33, 29, 51, 32, 44, 53,
    9,  47, 18, 49, 11, 36, 43, 13, 45, 16, 40, 10, 42, 28, 34, 8,  38, 23, 30};

void applyMoveInto(__private Permutation source, __constant Permutation move,
                   __private Permutation destination) {
  for (uchar i = 0; i < PERM_SIZE; i++) {
    destination[i] = source[move[i]];
  }
}

int scorePermutation(const Permutation move) {
  uchar changed = 0;

  for (uchar i = 0; i < PERM_SIZE; i++) {
    // LUHUHUHUHDHDHUHUHUHUHDHDL lets us rotate these independent.
    if (i == 44 || i == 36 || i == 43)
      continue;
    changed += (move[i] != i);
  }

  return changed == 0 ? 100 : changed;
}

void updateRecord(const Permutation current, const uchar moves[MAX_MOVES],
                  const char suffix, __private BestRecord *state) {

  int score = scorePermutation(current);

  if (score < state->score) {
    state->score = score;
    for (uchar i = 0; i < MAX_MOVES; i++) {
      state->moves[i] = moves[i];
    }
    state->suffix = suffix;
  }
}

__kernel void searchBestPermutation(
    __global const uchar inputPerms[][PERM_SIZE], // [numWorkers][PERM_SIZE]
    __global BestRecord *outputStates, // [numWorkers][sizeof(BestRecord)]
    const uint steps) {
  // Unpack cpu data
  int gid = get_global_id(0);
  int depth = 0;
  uchar currentMoves[MAX_MOVES];
  // Permutation scratch;
  Permutation fullPermutationStack[MAX_MOVES + 2];
  for (int i = 0; i < PERM_SIZE; i++) {
    fullPermutationStack[0][i] = inputPerms[gid][i];
  }
  BestRecord record;
  record.score = 1000;
  record.suffix = 0;
  for (uchar i = 0; i < MAX_MOVES; i++) {
    record.moves[i] = 0;
    currentMoves[i] = 0;
  }
  Permutation *permutationStack = &fullPermutationStack[1];
  for (int i = 0; i < MAX_MOVES; i++) {
    applyMoveInto(permutationStack[i - 1], PERM_LU, permutationStack[i]);
  }

  int currentstep = 0;
  while (true) {
    // currentstep++;
    // if (currentstep > steps)
    //   break;

    // Increment the rightmost currentMoves value, carrying if we hit 6.
    // 0  0  1 -> 0  0  [2]
    // 0  0  5 -> 0 [1]  6
    // 0  3  5 -> 0 [3]  6
    // Note 5 5 5 -> returns as the carries take depth to -1.
    depth = MAX_MOVES;
    do {
      depth--;
      if (depth < 0) {
        outputStates[gid] = record;
        return;
      }
      currentMoves[depth]++;
    } while (currentMoves[depth] == 6);

    // at this point, depth is the index of the right most non 6 value, we just
    // incremented it. 
    switch (currentMoves[depth]) {
    case 1:
      applyMoveInto(permutationStack[depth - 1], PERM_LD,
                    permutationStack[depth]);
      break;
    case 2:
      applyMoveInto(permutationStack[depth - 1], PERM_HU,
                    permutationStack[depth]);
      break;
    case 3:
      applyMoveInto(permutationStack[depth - 1], PERM_HD,
                    permutationStack[depth]);
      break;
    case 4:
      applyMoveInto(permutationStack[depth - 1], PERM_RU,
                    permutationStack[depth]);
      break;
    case 5:
      applyMoveInto(permutationStack[depth - 1], PERM_RD,
                    permutationStack[depth]);
      break;
    }
    // we now need to recompute everything to the right of the permutation we
    // changed, starting back at LU

    // 0  0  [2] -> 0  0 [2]
    // 0 [1]  6  -> 0  1 [0]
    // 0 [3]  6  -> 0  3 [0]
    for (depth++; depth < MAX_MOVES; depth++) {
      applyMoveInto(permutationStack[depth - 1], PERM_LU,
                    permutationStack[depth]);
      currentMoves[depth] = 0;
    }

    // Now check each permutation with {nothing, left, right, half} turns after.
    updateRecord(permutationStack[MAX_MOVES - 1], currentMoves, 0, &record);

    applyMoveInto(permutationStack[MAX_MOVES - 1], PERM_L, permutationStack[MAX_MOVES]);
    updateRecord(permutationStack[MAX_MOVES], currentMoves, 1, &record);

    applyMoveInto(permutationStack[MAX_MOVES - 1], PERM_R, permutationStack[MAX_MOVES]);
    updateRecord(permutationStack[MAX_MOVES], currentMoves, 2, &record);

    applyMoveInto(permutationStack[MAX_MOVES - 1], PERM_H, permutationStack[MAX_MOVES]);
    updateRecord(permutationStack[MAX_MOVES], currentMoves, 3, &record);
  }
}
