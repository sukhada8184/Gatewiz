from sklearn.datasets import load_iris

# Load the Iris dataset
iris = load_iris()

# Features: sepal length, sepal width, petal length, petal width
X = iris.data

# Target: species (0, 1, 2)
y = iris.target

# Optionally, you can print the data or target
print("Features:\n", X)
print("Target:\n", y)
