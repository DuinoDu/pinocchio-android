#include <pinocchio/multibody/model.hpp>
#include <pinocchio/multibody/data.hpp>
#include <pinocchio/algorithm/kinematics.hpp>

int main()
{
  pinocchio::Model model;
  pinocchio::Data data(model);
  pinocchio::forwardKinematics(model, data, pinocchio::neutral(model));
  return 0;
}
