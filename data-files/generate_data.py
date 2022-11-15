import numpy as np

# fix random seed
np.random.seed(0)

# generate data sets
for i in range(1, 6):
    A = np.random.rand(2000,4)
    np.savetxt(f"4D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(2000,8)
    np.savetxt(f"8D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(2000,12)
    np.savetxt(f"12D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(2000,16)
    np.savetxt(f"16D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")
    A = np.random.rand(2000,20)
    np.savetxt(f"20D_data_{i}.csv", A, delimiter=" ", fmt="%.8f", newline="\r\n")


