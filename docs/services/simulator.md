## Simulator

**_Summary_**:

In this step, users generate the field library by running simulations for selected electrodes and choosing isotropic or anisotropic white matter conductivity. The final electrode is the reference electrode and is always included. The selected electrodes determine which simulations are run and which electrodes are available for optimization in the following [TI Analysis](/docs/services/post_processing.md) step.

----

In this step, the field library described in [**_Electromagnetic Modeling_**](/docs/background/electromagnetic_modeling.md) is generated. Use the electrode selection menu to choose which electrodes to simulate. The final electrode is the reference electrode and cannot be deselected. [**TI Analysis**](/docs/services/post_processing.md) optimizes over the electrodes that have been simulated. If you want to consider additional electrodes later, return to the Simulator and run simulations for electrodes that have not yet been simulated.

Choose whether to use `isotropic` or `anisotropic` white matter conductivity. Anisotropic conductivity is available only if DTI data was extracted in the Personalizer step. Select a machine size for the simulations. `MEDIUM` is the default and safer option because it has a larger RAM buffer, while `SMALL` uses fewer credits and may be sufficient for most users. To save credits, you can try `SMALL` first. If simulations start failing, hit `Reset` and switch to `MEDIUM`.

Click `Setup` to start the simulations. Review the estimated cost and confirm to proceed. This is a premium feature that uses credits; see [**_Billing Center_**](/docs/platform_introduction/billing_center.md) for information about acquiring credits. The cost estimate is approximate and can vary with factors such as internet speed and connectivity to AWS servers.

The progress display and per-simulation status table let you track the run. The logger window shows messages from the simulator. Once the simulations are complete, click `Export` to download and compile the results needed for the following steps.

<br>
<p align="center">
  <img width="90%" src="/assets/quickguide/simulator.png">
</p>

The Simulator interface has the following elements:

1. **_Electrode Selection_**

   Choose which electrodes to simulate. The final electrode is the reference electrode and is always included. [**TI Analysis**](/docs/services/post_processing.md) optimizes over the electrodes that have been simulated. You can return later to simulate additional electrodes that have not yet been simulated.

2. **_White Matter Conductivity Selection_**

   Choose `isotropic` or `anisotropic` white matter conductivity. Anisotropic conductivity is available only when DTI was extracted in the [**Personalizer**](/docs/services/personalizer.md) step.

3. **_Machine Specs Selection_**

   Select `SMALL` or `MEDIUM` to choose the RAM and CPU resources for the machines running the simulations. `MEDIUM` is the default and safer option because it provides a larger RAM buffer, but `SMALL` may be sufficient for most users and uses fewer credits. To save credits, try `SMALL` first. If simulations start failing, hit `Reset` and switch to `MEDIUM`.

4. **_Simulation Cost Estimation_**

   Shows the estimated credit cost based on the selected simulations and machine size. This is an approximation; the actual cost can vary with factors such as internet speed and connectivity to AWS servers. Confirm the estimate to start the simulations.

5. **_Simulation Progress Visualization_**

   Shows overall progress and a table with the status of each simulation.

6. **_Logger Window_**

   Displays messages from the simulator.

You can now click to the arrow on the right side of the browser to move to [**TI Analysis**](/docs/services/post_processing.md).
