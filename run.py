from NasMIMODetector import *
from lNSA_MMSE import *
from parse_formula_new import *
import time


detector_output_path = "detector_output.txt"
RED = '\033[0;31m'
RECOVER = '\033[0m'

if __name__ == "__main__":
    config = dict()
    print(f"请输入发射天线数量（Nt）:")
    nt = input()
    print(f"请输入接收天线数量（Nr）:")
    nr = input()
    print(f"请输入调制阶数（ModType）:")
    modtype = input()
    print(f"请输入可学习MIMO检测器的迭代次数（N_ITER）:")
    n_iter = input()
    print(f"{RED}MIMO检测器训练开始...{RECOVER}")
    config['Nt'] = int(nt)
    config['Nr'] = int(nr)
    config['ModType'] = int(modtype)
    config['N_ITER'] = int(n_iter)
    config['DETECTOR_OUTPUT_PATH'] = detector_output_path
    config['EPOCHS'] = 200
    Tx = config['Nt']
    Rx = config['Nr']
    with open(detector_output_path, "w", encoding="utf-8", errors='ignore') as f:
         f.write("\n")
    mimo_exp = MIMOExperiment(config)
    mimo_exp.run()
    print(f"{RED}训练结束，以下是学习到的迭代检测公式...\n{RECOVER}")
    mimo_exp.model.print_formula_symbolic(log_path=detector_output_path)
    with open(detector_output_path, "r", encoding="utf-8", errors='ignore') as f:
        equations = f.read()
    print(f"{equations}")
    # halt for 2 seconds
    time.sleep(5)
    print(f"{RED}生成循环表示和空时变换矩阵...\n{RECOVER}")
    time.sleep(2)
    gen = SystolicCodeGenerator(max_add_ops=4)   
    code_list, stt_list, var_list = gen.process(equations)
    code_list = code_list[1:]
    stt_list = stt_list[1:]
    code_list_rep = []
    # print(var_list)
    for code, stt in zip(code_list, stt_list):
        print(f"Code\n: {code}")
        print(f"STT\n: {stt}")
    code_list = compact_operators(code_list)
    for code in code_list:
        # replace "{Rx}" with Rx
        code1 = code.replace("{Rx}", str(Rx))
        code2 = code1.replace("{Tx}", str(Tx))
        # get rid of all spaces
        # code2 = " ".join(code2.split())
        code_list_rep.append(code2)
    print(f"{RED}生成RTL代码...\n{RECOVER}")
    time.sleep(1)
    GenlNSA(Tx=Tx, Rx=Rx, ConfigFileName="./config.json", GenRoot="./RTL",var_name_dict=var_list, code=code_list_rep, stt_matrix=stt_list)