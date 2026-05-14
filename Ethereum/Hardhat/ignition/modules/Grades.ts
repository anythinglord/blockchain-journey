import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("GradesModule", (m) => {
    const grades = m.contract("Grades");

    return { grades };
});
