const { body } = require("express-validator");

exports.createTaskValidator = [
  body("title")
    .notEmpty().withMessage("Task title is required"),

  body("status")
    .optional()
    .isIn(["pending", "in_progress", "done"])
    .withMessage("Invalid task status"),

  body("priority")
    .optional()
    .isIn(["low", "medium", "high"])
    .withMessage("Invalid priority value"),

  body("userId")
    .notEmpty().withMessage("User ID is required")
    .isMongoId().withMessage("Invalid User ID")
];

exports.updateTaskValidator = [
  body("title")
    .optional()
    .notEmpty().withMessage("Title cannot be empty"),

  body("status")
    .optional()
    .isIn(["pending", "in_progress", "done"])
    .withMessage("Invalid task status"),

  body("priority")
    .optional()
    .isIn(["low", "medium", "high"])
    .withMessage("Invalid priority value")
];
