# /// script
# requires-python = ">=3.14"
# dependencies = [
#     "matplotlib>=3.10.9",
#     "numpy>=2.4.6",
#     "scipy>=1.17.1",
# ]
# ///

import numpy as np
import matplotlib
# # Force 'Agg' backend to allow headless rendering without standard GUI windows (prevents freezing in terminal)
# matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.ndimage import gaussian_filter

def bp_to_migration(bp, max_bp=10000, min_bp=100):
    """
    Calculate migration distance based on base pair size.
    Simulates real gel electrophoresis where distance is inversely proportional to log10(bp).
    """
    log_bp = np.log10(bp)
    log_max = np.log10(max_bp)
    log_min = np.log10(min_bp)
    
    # Map to relative vertical position from 0.1 to 0.9
    relative_pos = 0.1 + 0.8 * (log_max - log_bp) / (log_max - log_min)
    return relative_pos

# We use the frequencies of harmonic series as DNA bands
marker_i = [2 ** (i / 12) for i in [0, 4, 7, 12, 16, 19, 24, 28, 31]]
marker_ii = [2 ** (i / 12) for i in [2, 5, 9, 11, 14, 17, 21, 23, 26, 29, 33, 35]]

def lane_of_note(n):
    return [i * 2 ** (n / 12) for i in range(1, 4)]

def frequency_to_migration(f, max_f=max(max(marker_i), max(marker_ii)), min_f=1):
    return 0.1 + (f - min_f) / (max_f - min_f) * 0.8

def generate_gel_image():
    # 1. Initialize canvas resolution (Y-axis = migration direction, X-axis = lanes)
    height, width = 600, 500
    gel = np.zeros((height, width))
    
    # 2. Define lane configurations (X-coordinate proportions and DNA bands in bp)
    lanes = {
        0.15: {"name": "Marker I", "bands": marker_i},
        0.35: {"name": "Lane 1",  "bands": lane_of_note(0)},
        0.55: {"name": "Lane 2",  "bands": lane_of_note(4)},
        0.75: {"name": "Lane 3",  "bands": lane_of_note(7)},
        0.90: {"name": "Marker II",  "bands": marker_ii}
    }
    
    band_width = 50      # Width of the bands in pixels
    band_thickness = 4   # Initial thickness of the bands
    
    # 3. Draw sample wells and DNA bands
    for x_prop, data in lanes.items():
        x_center = int(x_prop * width)
        x_start = x_center - band_width // 2
        x_end = x_center + band_width // 2
        
        # Draw a faint outline for the sample well loading slot at the top
        gel[20:30, x_start:x_end] = 0.15
        
        # Draw the individual DNA bands
        for bp in data["bands"]:
            # y_prop = bp_to_migration(bp)
            y_prop = frequency_to_migration(bp)
            y_center = int(y_prop * height)
            y_start = y_center - band_thickness // 2
            y_end = y_center + band_thickness // 2
            
            # Simulate real dye binding: larger fragments bind more dye and appear brighter
            intensity = 0.5 + 0.5 * (np.log10(bp) / 4.0)
            intensity = min(max(intensity, 0.4), 1.0)
            
            gel[y_start:y_end, x_start:x_end] = intensity

    # 4. Simulate physical diffusion using a Gaussian filter (blurs band edges naturally)
    # sigma=(vertical blur, horizontal blur) -> higher vertical blur mimics running artifacts
    gel_blurred = gaussian_filter(gel, sigma=(4, 2))
    
    # 5. Add background noise to replicate UV transilluminator grain texture
    noise = np.random.normal(0, 0.04, gel.shape)
    gel_final = np.clip(gel_blurred + noise, 0, 1)
    
    # 6. Plotting and styling
    fig, ax = plt.subplots(figsize=(6, 7), facecolor='#111111')
    
    # Use 'inferno' colormap to mimic fluorescent nucleic acid stains (like EB or GelRed)
    # Switch to cmap='gray' for a traditional black-and-white gel look
    ax.imshow(gel_final, cmap='inferno', aspect='auto')
    
    # Configure X-axis lane labels
    ax.set_xticks([int(p * width) for p in lanes.keys()])
    ax.set_xticklabels([d["name"] for d in lanes.values()], color='white', fontsize=12)
    
    # Hide Y-axis coordinates and clean up borders
    ax.set_yticks([])
    ax.tick_params(axis='x', colors='white', length=0)
    for spine in ax.spines.values():
        spine.set_color('#333333')
        
    plt.title("Simulated Agarose Gel (UV Transillumination)", color='white', pad=20, fontsize=14)
    plt.tight_layout()
    plt.show(block=True)
    
    # # 7. Save the final output image directly to disk
    # output_filename = "simulated_gel.png"
    # plt.savefig(output_filename, dpi=300, facecolor=fig.get_facecolor(), edgecolor='none')
    # plt.close(fig) # Free up memory allocation
    
    # print(f"🎉 Success! The gel image has been saved to your directory as: {output_filename}")

if __name__ == "__main__":
    generate_gel_image()
