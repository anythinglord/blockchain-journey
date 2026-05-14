import assert from "node:assert/strict";
import { describe, it } from "node:test";

import { network } from "hardhat";
import { getAddress, keccak256, toBytes } from "viem";

describe("Grades", async function () {
  const { viem } = await network.create();
  const publicClient = await viem.getPublicClient();

  it("Should set the deployer as the teacher", async function () {
    const grades = await viem.deployContract("Grades");
    const [deployer] = await viem.getWalletClients();

    assert.equal(await grades.read.teacher(), getAddress(deployer.account.address));
  });

  it("Should emit a StudentEvaluated event when evaluating a student", async function () {
    const grades = await viem.deployContract("Grades");

    const studentId = "2025-001";
    const grade = 85n;

    const expectedHash = keccak256(toBytes(studentId));

    await viem.assertions.emitWithArgs(
      grades.write.evaluate([studentId, grade]),
      grades,
      "StudentEvaluated",
      [expectedHash],
    );
  });

  it("Should store and return the correct grade", async function () {
    const grades = await viem.deployContract("Grades");

    const studentId = "2025-001";
    const grade = 92n;

    await grades.write.evaluate([studentId, grade]);

    const stored = await grades.read.viewGrade([studentId]);
    assert.equal(stored, grade);
  });

  it("Should return 0 for a student that has not been evaluated", async function () {
    const grades = await viem.deployContract("Grades");

    const stored = await grades.read.viewGrade(["nonexistent"]);
    assert.equal(stored, 0n);
  });

  it("Should revert if a non-teacher tries to evaluate", async function () {
    const grades = await viem.deployContract("Grades");
    const [, otherAccount] = await viem.getWalletClients();

    await assert.rejects(
      () =>
        otherAccount.writeContract({
          address: grades.address,
          abi: grades.abi,
          functionName: "evaluate",
          args: ["student123", 85n],
        }),
      // viem wraps the revert reason in a ContractFunctionExecutionError
    );
  });
});
