require "test_helper"

class TodoTest < ActiveSupport::TestCase
  def setup
    @todo = Todo.new(
      title: "My Task",
      description: "This is a task description",
      status: "pending"
    )
  end

  test "valid with all required attributes" do
    assert @todo.valid?
  end

  test "invalid without title" do
    @todo.title = nil
    assert_not @todo.valid?
    assert_includes @todo.errors[:title], "can't be blank"
  end

  test "invalid with short title" do
    @todo.title = "Hi"
    assert_not @todo.valid?
    assert_includes @todo.errors[:title], "is too short (minimum is 3 characters)"
  end

  test "invalid without description" do
    @todo.description = nil
    assert_not @todo.valid?
    assert_includes @todo.errors[:description], "can't be blank"
  end

  test "invalid with short description" do
    @todo.description = "abc"
    assert_not @todo.valid?
    assert_includes @todo.errors[:description], "is too short (minimum is 4 characters)"
  end

  test "valid allows duplicate descriptions" do
    @todo.save!
    duplicate_todo = Todo.new(
      title: "Another Task",
      description: @todo.description, # same description allowed now
      status: "pending"
    )
    assert duplicate_todo.valid?
  end

  test "invalid without status" do
    @todo.status = nil
    assert_not @todo.valid?
    assert_includes @todo.errors[:status], "can't be blank"
  end
end