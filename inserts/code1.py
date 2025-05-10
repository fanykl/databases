import math

# Χωρητικότητες για κάθε stage_id (1 έως 30)
maximum_capacities = [
    45, 35, 50, 48, 40, 38, 25, 49, 30, 44,
    42, 50, 40, 30, 25, 35, 36, 50, 45, 48,
    32, 50, 39, 33, 29, 41, 46, 47, 38, 50
]

# Υπολογισμός προσωπικού για κάθε stage_id
for stage_id, capacity in enumerate(maximum_capacities, start=1):
    security = math.ceil(capacity * 0.05)
    support = math.ceil(capacity * 0.02)
    print(f"Stage ID {stage_id}: Χωρητικότητα {capacity} => Security: {security}, Support: {support}")
