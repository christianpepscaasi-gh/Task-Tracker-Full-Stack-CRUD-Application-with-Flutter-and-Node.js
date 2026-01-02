const User = require("../models/User");
const AppError = require("../utils/AppError");

// CREATE
exports.createUser = async (req, res, next) => {
  try {
    const user = await User.create(req.body);
    res.status(201).json(user);
  } catch (error) {
    next(error);
  }
};

// READ ALL
// READ ALL + SEARCH + FILTER
exports.getUsers = async (req, res, next) => {
  try {
    const { search, role } = req.query;

    let query = {};

    // Filter by role
    if (role) {
      query.role = role;
    }

    // Search by name or email
    if (search) {
      query.$or = [
        { name: { $regex: search, $options: "i" } },
        { email: { $regex: search, $options: "i" } }
      ];
    }

    const users = await User.find(query).sort({ createdAt: -1 });
    res.json(users);
  } catch (error) {
    next(error);
  }
};

// READ ONE
exports.getUserById = async (req, res, next) => {
  try {
    const user = await User.findById(req.params.id);

    if (!user)
      return next(new AppError("User not found", 404));

    res.json(user);
  } catch (error) {
    next(error);
  }
};

// UPDATE
exports.updateUser = async (req, res, next) => {
  try {
    const user = await User.findByIdAndUpdate(
      req.params.id,
      req.body,
      { new: true, runValidators: true }
    );

    if (!user)
      return res.status(404).json({ message: "User not found" });

    res.json(user);
  } catch (error) {
    next(error);
  }
};

// DELETE
exports.deleteUser = async (req, res, next) => {
  try {
    const user = await User.findByIdAndDelete(req.params.id);

    if (!user)
      return next(new AppError("User not found", 404));

    res.json({ message: "User deleted successfully" });
  } catch (error) {
    next(error);
  }
};
