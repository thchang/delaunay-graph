import numpy as np

# fix random seed
np.random.seed(0)

# generate data sets
for i in range(1, 6):
    A = np.random.rand(10000,2)
    np.savetxt(f"2D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(10000,4)
    np.savetxt(f"4D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(10000,6)
    np.savetxt(f"6D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(10000,8)
    np.savetxt(f"8D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(10000,10)
    np.savetxt(f"10D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(10000,20)
    np.savetxt(f"20D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")


