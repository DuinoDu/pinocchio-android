#include <gtest/gtest.h>

#include <pinocchio/algorithm/frames.hpp>
#include <pinocchio/algorithm/jacobian.hpp>
#include <pinocchio/algorithm/joint-configuration.hpp>
#include <pinocchio/algorithm/kinematics.hpp>
#include <pinocchio/algorithm/rnea.hpp>
#include <pinocchio/multibody/data.hpp>
#include <pinocchio/multibody/model.hpp>
#include <pinocchio/multibody/sample-models.hpp>

namespace
{

pinocchio::Model makeManipulatorModel()
{
  pinocchio::Model model;
  pinocchio::buildModels::manipulator(model);
  return model;
}

} // namespace

TEST(PinocchioAndroidSmokeTest, BuildsSampleManipulator)
{
  const pinocchio::Model model = makeManipulatorModel();

  EXPECT_GT(model.nq, 0);
  EXPECT_GT(model.nv, 0);
  EXPECT_GT(model.njoints, 1);
  EXPECT_EQ(model.nq, model.nv);
}

TEST(PinocchioAndroidSmokeTest, RunsForwardKinematics)
{
  const pinocchio::Model model = makeManipulatorModel();
  pinocchio::Data data(model);
  const Eigen::VectorXd q = pinocchio::neutral(model);

  pinocchio::forwardKinematics(model, data, q);
  pinocchio::updateFramePlacements(model, data);

  ASSERT_EQ(data.oMi.size(), model.njoints);
  EXPECT_TRUE(data.oMi.back().translation().allFinite());
  EXPECT_TRUE(data.oMi.back().rotation().allFinite());
}

TEST(PinocchioAndroidSmokeTest, ComputesJointJacobian)
{
  const pinocchio::Model model = makeManipulatorModel();
  pinocchio::Data data(model);
  const Eigen::VectorXd q = pinocchio::neutral(model);
  Eigen::Matrix<double, 6, Eigen::Dynamic> jacobian(6, model.nv);
  jacobian.setZero();

  pinocchio::computeJointJacobian(model, data, q, model.njoints - 1, jacobian);

  EXPECT_EQ(jacobian.rows(), 6);
  EXPECT_EQ(jacobian.cols(), model.nv);
  EXPECT_TRUE(jacobian.allFinite());
}

TEST(PinocchioAndroidSmokeTest, ComputesInverseDynamics)
{
  const pinocchio::Model model = makeManipulatorModel();
  pinocchio::Data data(model);
  const Eigen::VectorXd q = pinocchio::neutral(model);
  const Eigen::VectorXd v = Eigen::VectorXd::Zero(model.nv);
  const Eigen::VectorXd a = Eigen::VectorXd::Zero(model.nv);

  const Eigen::VectorXd tau = pinocchio::rnea(model, data, q, v, a);

  EXPECT_EQ(tau.size(), model.nv);
  EXPECT_TRUE(tau.allFinite());
}
