#include <stdio.h>
#include <stdint.h>

// === 全局状态区 (硬件寄存器) ===
uint8_t PC = 0;
uint8_t R[4] = {0};
uint8_t mem[8] = {
    0x8A, // 0: 0b10_00_1010 -> li r0, 10
    0x90, // 1: 0b10_01_0000 -> li r1, 0
    0xA0, // 2: 0b10_10_0000 -> li r2, 0
    0xB1, // 3: 0b10_11_0001 -> li r3, 1
    0x17, // 4: 0b00_01_01_11 -> add r1, r1, r3
    0x29, // 5: 0b00_10_10_01 -> add r2, r2, r1
    0xD1, // 6: 0b11_0100_01 -> bner0 r1, 4
    0xDF  // 7: 0b11_0111_11 -> bner0 r3, 7
};

// === 模块1：取指 ===
uint8_t fetch() {
    return mem[PC];
}

// === 模块2：译码 (用结构体打包，相当于接口) ===
typedef struct {
    uint8_t opcode, rd, rs1, rs2, imm，addr;
} DecodedInst;

DecodedInst decode(uint8_t inst) {
    DecodedInst d;
    d.opcode = inst >> 6; 
    d.rd = (inst >> 4) & 0x03;
    d.rs1 = (inst >> 2) & 0x03;
    d.rs2 = inst & 0x03;
    d.imm = inst & 0x0F;
    d.addr = (inst >> 2) & 0x0F;
    return d;
}

// === 模块3：执行 ===
// 返回计算结果，或者跳转地址
void execute(DecodedInst d) {
    switch (d.opcode) {
        case 0b00: // add
            R[d.rd] = R[d.rs1] + R[d.rs2];
            break;
        case 0b10: // li
            R[d.rd] = d.imm;
            break;
        case 0b11: // bner
            // 这里暂时不更新PC，放到 Update 阶段做
            break;
    }
}

// === 模块4：更新 ===
void update(DecodedInst d) {
    if (d.opcode == 0b11) {
        // bner0 指令的特殊更新逻辑
        if (R[0] != R[d.rs2]) {
            PC = d.addr; // 提取 inst[5:2] 作为地址 
        } else {
            PC++;
        }
    } else {
        PC++; // 普通指令，PC+1
    }
}

// === 顶层连线：时钟发生器 ===
void inst_cycle() {
    uint8_t inst = fetch();      // 1. 取指
    DecodedInst d = decode(inst);// 2. 译码
    execute(d);                  // 3. 执行
    update(d);                   // 4. 更新
}

int main() {
    int cycle = 0;
    while (1) {
        inst_cycle(); // 每调用一次，就是过一个时钟周期
        printf("Cycle %d: PC=%d, R2=%d\n", cycle, PC, R[2]);
        
        if (PC == 7) break; // 停机条件
        cycle++;
    }
    return 0;
}

