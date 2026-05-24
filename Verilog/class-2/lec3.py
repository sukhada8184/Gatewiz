import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import minimize
from sklearn.datasets import make_blobs

# Generate some synthetic data
np.random.seed(0)
X = np.vstack([np.random.randn(20, 2) - [2, 2], np.random.randn(20, 2) + [2, 2]])
y = np.hstack([-np.ones(20), np.ones(20)])

# HARD SVM 
def hard_svm_objective(wb, X, y):
    w = wb[:-1]
    return 0.5 * np.dot(w, w)  # Minimize ||w||^2 / 2

def hard_margin_constraint(wb, X, y, i):
    w = wb[:-1]
    b = wb[-1]
    return y[i] * (np.dot(X[i], w) + b) - 1

constraints_hard = [{
    'type': 'ineq',
    'fun': hard_margin_constraint,
    'args': (X, y, i)
} for i in range(len(y))]

n_features = X.shape[1]
initial_wb = np.zeros(n_features + 1)
result_hard = minimize(hard_svm_objective, initial_wb, args=(X, y), constraints=constraints_hard, method='SLSQP')
wb_hard = result_hard.x
w_hard = wb_hard[:-1]
b_hard = wb_hard[-1]

#SOFT SVM 
# overfit 
# less margin 
def soft_svm_objective(wb, X, y, C):
    w = wb[:-1]
    b = wb[-1]
    hinge_loss = np.maximum(0, 1 - y * (np.dot(X, w) + b))
    return 0.5 * np.dot(w, w) + C * np.sum(hinge_loss)

C = 1  
result_soft = minimize(soft_svm_objective, initial_wb, args=(X, y, C), method='SLSQP')
wb_soft = result_soft.x
w_soft = wb_soft[:-1]
b_soft = wb_soft[-1]

# PLOTTING FUNCTION 
def plot_decision_boundary(w, b, X, y, title):
    plt.scatter(X[:, 0], X[:, 1], c=y, s=30, cmap=plt.cm.Paired)

    # Plot decision boundary
    xlim = plt.gca().get_xlim()
    ylim = plt.gca().get_ylim()

    xx = np.linspace(xlim[0], xlim[1], 100)
    yy = -(w[0] * xx + b) / w[1]
    plt.plot(xx, yy, 'k-', label='Decision boundary')

    # Margins
    margin = 1 / np.sqrt(np.sum(w ** 2))
    yy_margin_up = yy + margin
    yy_margin_down = yy - margin
    plt.plot(xx, yy_margin_up, 'k--', label='Margin')
    plt.plot(xx, yy_margin_down, 'k--')

    plt.title(title)
    plt.xlabel("Feature 1")
    plt.ylabel("Feature 2")
    plt.legend()
    plt.show()


plot_decision_boundary(w_hard, b_hard, X, y, "Hard SVM")
plot_decision_boundary(w_soft, b_soft, X, y, "Soft SVM")