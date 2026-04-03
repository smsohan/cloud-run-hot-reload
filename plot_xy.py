import matplotlib.pyplot as plt

# Data
x = [1, 2, 3]
y = [10, 30, 68]

# Plot
plt.plot(x, y, marker="o", linestyle="-", color="blue")
plt.title("x vs y")
plt.xlabel("x")
plt.ylabel("y")
plt.grid(True)

plt.show()
