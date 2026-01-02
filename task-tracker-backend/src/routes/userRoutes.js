const express = require("express");
const router = express.Router();

const {
  createUser,
  getUsers,
  getUserById,
  updateUser,
  deleteUser
} = require("../controllers/userController");

const {
  createUserValidator,
  updateUserValidator
} = require("../validators/userValidator");

const validate = require("../middleware/validate");

router.post("/", createUserValidator, validate, createUser);
router.get("/", getUsers);
router.get("/:id", getUserById);
router.put("/:id", updateUserValidator, validate, updateUser);
router.delete("/:id", deleteUser);

module.exports = router;
