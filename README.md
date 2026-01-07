# Hyperdirective Antenna Array Design for Autonomous Vehicle Communications

## 📡 Project Overview

This academic project focuses on the **study, design, and optimization of a planar hyperdirective antenna array** intended for **autonomous vehicle communication systems**. The work combines **antenna theory**, **electromagnetic modeling**, and **optimization algorithms** to meet stringent performance constraints within a limited physical area.

The project was carried out as part of the **Telecommunications Engineering curriculum** at the **National Engineering School of Tunis (ENIT)** during the **2023–2024 academic year**.

---

## 🎯 Project Objectives

The main objective of this project is to design an antenna array that satisfies **high directivity and ultra-narrow beamwidth requirements** under strict dimensional constraints:

- **Operating frequency:** 3.6 GHz
- **Target directivity:** ≈ 30 dB
- **Beamwidth:** ≈ 1°
- **Available surface:** 18 cm × 18 cm
- **Target application:** Wireless communication for autonomous vehicles

Achieving these specifications simultaneously represents a complex engineering challenge due to trade-offs between **directivity**, **array size**, **side-lobe levels**, and **computational complexity**.

---

## 🚗 Application Context

Autonomous vehicles rely heavily on **reliable, low-latency wireless communication** for:

- Vehicle-to-Vehicle (V2V) communication
- Vehicle-to-Infrastructure (V2I) communication
- Real-time sensing, coordination, and safety-critical decision-making

A **hyperdirective antenna array** enables:
- Highly focused radiation patterns
- Reduced interference from unwanted directions
- Improved communication reliability in dynamic and dense environments

---

## 🧠 Technical Methodology

### 1. Antenna Array Theory

The project begins with a detailed study of **antenna array fundamentals**, including:
- Radiation patterns
- Directivity and gain
- Antenna efficiency
- Planar antenna array configurations

A **rectangular planar antenna array** was selected due to its compact structure and suitability for beamforming applications.

---

### 2. Mathematical Modeling

The antenna array behavior is modeled using the **array factor formulation**, which takes into account:
- The number of radiating elements along the X and Y axes
- Inter-element spacing
- Phase excitation and amplitude distribution

The resulting radiation pattern is obtained through the superposition of all antenna elements.

---

### 3. Genetic Algorithm Optimization 🧬

To solve the constrained optimization problem, I implemented a **Genetic Algorithm (GA)** in **Python**.

#### Motivation for Using a Genetic Algorithm
- Well-suited for **non-linear and non-differentiable optimization problems**
- Efficient exploration of large search spaces
- Robust against local optima

#### Genetic Algorithm Workflow
- Random initialization of antenna array configurations
- Fitness function based on:
  - Maximization of main lobe radiation
  - Penalization of beamwidth deviation from 1°
- Selection of best-performing individuals
- Application of crossover and mutation operators
- Iterative evolution toward optimal solutions

---

### 4. Dolph–Chebyshev Optimization (Alternative Approach)

To further improve performance, an alternative optimization strategy based on the **Dolph–Chebyshev method** was explored.

This method:
- Enforces uniform side-lobe levels
- Provides a better trade-off between main-lobe width and side-lobe suppression
- Reduces the number of optimization parameters by fixing excitation amplitudes analytically

The Chebyshev-based excitation was also extended to a **2D planar antenna array**.

---

## 📊 Results

### Genetic Algorithm Optimized Configuration

The optimized antenna array obtained using the genetic algorithm is characterized by:

- **Number of elements (X-axis):** 4
- **Number of elements (Y-axis):** 5
- **Inter-element spacing (dx):** 0.0644 m
- **Inter-element spacing (dy):** 0.00556 m
- **Achieved beamwidth:** ≈ 1.13°

The resulting radiation pattern exhibits strong directivity and controlled side-lobe behavior.

---

### Chebyshev-Based Optimization Results

Using Dolph–Chebyshev excitation:
- The beamwidth was reduced to approximately **1°**
- Side lobes were uniformly suppressed
- Overall performance better matched the project specifications

---

## 🛠️ Tools & Technologies

- **Python**
- **Numerical computing and scientific modeling**
- **Genetic Algorithms**
- **Electromagnetic theory**
- **Antenna array analysis**
- **Radiation pattern visualization**

---

## 👤 Personal Contributions

Throughout this project, I personally:
- Studied and applied antenna array theory
- Developed mathematical models for planar antenna arrays
- Designed and implemented a complete genetic optimization framework
- Created custom fitness, crossover, and mutation functions
- Simulated radiation patterns and evaluated system performance
- Compared heuristic optimization with analytical Dolph–Chebyshev methods
- Analyzed results and proposed technical improvements

---

## 📚 Academic Information

- **Institution:** National Engineering School of Tunis (ENIT)
- **Department:** Information and Communication Technologies
- **Supervisor:** Mr. Taoufik Aguili
- **Author:** Hosni Jaafer
- **Academic Year:** 2023–2024

---

## 🚀 Skills Demonstrated

- Antenna array design and analysis
- Optimization algorithms (Genetic Algorithms)
- Wireless communication systems
- Scientific programming with Python
- Engineering problem-solving under constraints
- Technical documentation and academic reporting

---

## 🔮 Future Perspectives

Potential extensions of this work include:
- Adaptive and real-time beamforming
- Integration with autonomous vehicle mobility models
- Hardware prototyping and experimental validation
- AI-assisted antenna optimization techniques
- Multi-band antenna array designs

---

