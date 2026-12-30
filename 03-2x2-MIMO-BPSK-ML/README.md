
# 2×2 MIMO Wireless Communication using BPSK and ML Detection

## Objective
To design and simulate a 2×2 MIMO wireless communication system using BPSK modulation and evaluate its BER performance under Rayleigh fading and AWGN channel conditions.

## System Configuration
- Transmit antennas: 2
- Receive antennas: 2
- Modulation: BPSK
- Channel: Rayleigh fading
- Noise: AWGN
- Detection: Maximum Likelihood (ML)

## Methodology
1. Generate random binary information.
2. Map binary bits into BPSK symbols.
3. Generate a 2×2 Rayleigh fading channel matrix.
4. Add complex AWGN to the received signal.
5. Calculate the Euclidean distance for all possible transmitted symbol combinations.
6. Apply Maximum Likelihood detection.
7. Compare transmitted and detected bits.
8. Calculate BER for different SNR values.

## Performance Evaluation
The BER versus SNR curve is plotted using a semilogarithmic scale to evaluate system performance.

## Tools
- MATLAB

## Author
Mohit Sharma  
Electronics and Communication Engineering  
Rajasthan Technical University, Kota
