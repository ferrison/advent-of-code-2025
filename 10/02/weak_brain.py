from pathlib import Path
import re

import numpy as np
from scipy.optimize import LinearConstraint, milp, Bounds

def main():
    sum = 0
    input_path = Path("../input.txt")
    with open(input_path) as f:
        for line in f:
            joltages = re.search(r"\{(.*)\}", line).group(1).split(",")
            joltages = [int(c) for c in joltages]
            buttons = []
            for button_text in re.findall(r"\(([^)]+)\)", line):
                button_nums = {int(c) for c in button_text.split(",")}
                button = [1 if i in button_nums else 0 for i in range(len(joltages))]
                buttons.append(button)
            A = np.array(buttons)
            A = A.T
            B = joltages
            X = minimize_x(A, B)
            sum += np.sum(X)
    print(sum)


def minimize_x(A, B):
    n_vars = A.shape[1]

    c = np.ones(n_vars)

    constraint = LinearConstraint(A, lb=B, ub=B)

    bounds = Bounds(lb=0, ub=np.inf)

    integrality = np.ones(n_vars)

    res = milp(c=c, constraints=constraint, bounds=bounds, integrality=integrality)

    return np.round(res.x).astype(int)


if __name__ == "__main__":
    main()
