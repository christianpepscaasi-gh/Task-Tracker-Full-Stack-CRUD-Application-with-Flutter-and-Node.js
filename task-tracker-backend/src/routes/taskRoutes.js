const express = require("express");
const router = express.Router();

const {
  createTask,
  getTasks,
  getTaskById,
  updateTask,
  deleteTask,
  getTasksByUser
} = require("../controllers/taskController");

const {
  createTaskValidator,
  updateTaskValidator
} = require("../validators/taskValidator");

const validate = require("../middleware/validate");

router.post("/", createTaskValidator, validate, createTask);
router.get("/", getTasks);
router.get("/:id", getTaskById);
router.put("/:id", updateTaskValidator, validate, updateTask);
router.delete("/:id", deleteTask);

router.get("/user/:id", getTasksByUser);

module.exports = router;
