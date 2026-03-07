# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(employee)
    return unless employee

    if employee.admin_role?
      can :manage, :all
      return
    end

    if employee.manager_role?
      manager_abilities(employee)
      return
    end

    employee_abilities(employee)
  end

  private

  def manager_abilities(employee)
    my_store_id = employee.current_assignment&.store_id

    can :manage, Shift if Object.const_defined?("Shift")
    can :manage, ShiftJob if Object.const_defined?("ShiftJob")

    can :index, Store
    can :show, Store do |store|
      store.id == my_store_id
    end

    can :index, Assignment
    can :show, Assignment do |assignment|
      assignment.store_id == my_store_id
    end

    can :index, Employee
    can [:show, :edit, :update], Employee do |emp|
      Assignment.current.where(store_id: my_store_id, employee_id: emp.id).exists?
    end
  end

  def employee_abilities(employee)
    can :index, Assignment
    can :show, Assignment do |assignment|
      assignment.employee_id == employee.id
    end

    can [:show, :edit, :update], Employee do |emp|
      emp.id == employee.id
    end

    if Object.const_defined?("Shift")
      can [:time_clock, :time_in, :time_out], Shift
    end
  end
end
