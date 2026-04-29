import sys
from os.path import dirname
sys.path.append(dirname(dirname(__file__)))
sys.path.append(dirname(__file__))

import pytv
import re
from pytv.Converter import convert
from pytv.ModuleLoader import moduleloader
import math 

from enum import Enum
from PyTU import QuMode, OfMode, QuType
from Delay import ModuleDelay
from FxMatch import ModuleFxMatch
from Mul import ModuleMul
from Comp import ModuleComp

def fixed_point_binary(num, total_bits, fractional_bits):
    """
    将数字转换为固定点数二进制表示
    
    参数:
    num: 要转换的数字
    total_bits: 总位宽
    fractional_bits: 小数位宽
    
    返回:
    字符串格式: "总位宽'b二进制值'"
    """
    # 计算整数位宽
    integer_bits = total_bits - fractional_bits
    
    # 检查数值范围是否适合指定位宽
    if fractional_bits > 0:
        max_integer = (1 << (integer_bits - 1)) - 1
        max_fraction = 1 - (1.0 / (1 << fractional_bits))
        max_value = max_integer + max_fraction
        min_value = -(1 << (integer_bits - 1))
    else:
        # 纯整数情况
        max_value = (1 << (integer_bits - 1)) - 1
        min_value = -(1 << (integer_bits - 1))
    
    if num > max_value or num < min_value:
        raise ValueError(f"数值 {num} 超出指定位宽范围 [{min_value}, {max_value}]")
    
    # 计算缩放因子
    scale = 1 << fractional_bits
    scaled_num = int(round(num * scale))
    
    # 处理负数（二进制补码）
    if scaled_num < 0:
        scaled_num = (1 << total_bits) + scaled_num
    
    # 转换为二进制字符串
    binary_str = bin(scaled_num)[2:]
    
    # 确保长度正确（补前导0）
    if len(binary_str) > total_bits:
        # 如果超出位宽，截取低位
        binary_str = binary_str[-total_bits:]
    else:
        # 补前导0
        binary_str = binary_str.zfill(total_bits)
    
    return f"{total_bits}'b{binary_str}"
    
@convert
def ModuleHarddecision(QU:QuType, code_line, Eq, QU_MODE = QuMode.TRN.TCPL, OF_MODE = OfMode.WRP.TCPL):

    #/ module Harddecision(
    for id in range(1,len(Eq)):
        #/  i_data_`Eq[id]`,
        pass
    #/  o_data_`Eq[0]`
    #/    ,i_clk
    #/ );
    
    for id in range(1,len(Eq)):
        #/ input wire [`QU[Eq[id]].DWT-1`:0] i_data_`Eq[id]`;
        pass

    #/ output wire [`QU[Eq[0]].DWT-1`:0] o_data_`Eq[0]`;
    #/ reg [`QU[Eq[0]].DWT-1`:0] e;
    #/ input wire i_clk;

    
    for id in range(1,len(Eq)):
        #/ wire [`QU[Eq[id]].DWT-1`:0] data_`Eq[id]`;
        #/ assign data_`Eq[id]`= i_data_`Eq[id]`;
        pass
    
    #/ wire id0;
    #/ wire id1;
    #/ wire id2;
    #/ wire id3;
    #/ wire id4;
    #/ wire id5;
    #/ wire id6;
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q0;
 
    #/ assign Q0 = `fixed_point_binary(-6,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q1;
    #/ assign Q1 = `fixed_point_binary(-4,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q2;
    #/ assign Q2 = `fixed_point_binary(-2,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q3;
    #/ assign Q3 = `fixed_point_binary(0,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q4;
    #/ assign Q4 = `fixed_point_binary(2,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q5;
    #/ assign Q5 = `fixed_point_binary(4,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    #/ wire [`QU[Eq[1]].DWT-1`:0] Q6;
    #/ assign Q6 = `fixed_point_binary(6,QU[Eq[1]].DWT,QU[Eq[1]].FRAC)`;
    for i in range(7):
        inst_ports_comp = {
            "i_data_1":f"Q{i}",
            "i_data_2":f"data_{Eq[1]}",
            "o_gidx": f"id{i}",
        }
        ModuleComp(PORTS = inst_ports_comp, QU_IN_1 = QU[Eq[1]], QU_IN_2 = QU[Eq[1]], QU_OUT =QU[Eq[1]], N_PIPELINES = 0, QU_MODE=QU_MODE, OF_MODE=OF_MODE, IF_RST_N = False, IF_GIDX = True, IF_LIDX = False, IF_EIDX = False, IF_GVAL = False, IF_LVAL = False)
    
    #/ always @(posedge i_clk) begin
    #/   if(id0==1'b1)
    #/      e<=`fixed_point_binary(-7,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else if(id1==1'b1)
    #/      e<=`fixed_point_binary(-5,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else if(id2==1'b1) 
    #/      e<=`fixed_point_binary(-3,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else if(id3==1'b1) 
    #/      e<=`fixed_point_binary(-1,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else if(id4==1'b1) 
    #/      e<=`fixed_point_binary(1,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else if(id5==1'b1) 
    #/      e<=`fixed_point_binary(3,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else if(id6==1'b1) 
    #/      e<=`fixed_point_binary(5,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/   else 
    #/      e<=`fixed_point_binary(7,QU[Eq[0]].DWT,QU[Eq[0]].FRAC)`;
    #/ end
    #/ assign o_data_`Eq[0]`=e;
    #/ endmodule