# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Validator
        class ValidatorComponentPreview < ViewComponent::Preview
          # Email validator
          # @label Email Validator
          def email_validator
            render(InputField::Component.new(
              type: "email",
              placeholder: "[email protected]",
              required: true,
              validator: true
            ))
          end

          # Email validator with hint
          # @label Email with Hint
          def email_with_hint
            render(InputField::Component.new(
              type: "email",
              placeholder: "[email protected]",
              required: true,
              validator: true
            )) do |input|
              input.with_validator_hint { "Enter valid email address" }
            end
          end

          # Password requirement validator
          # @label Password Requirements
          def password_requirements
            render(InputField::Component.new(
              type: "password",
              placeholder: "Password",
              required: true,
              minlength: 8,
              pattern: "(?=.*\\d)(?=.*[a-z])(?=.*[A-Z]).{8,}",
              title: "Must be more than 8 characters, including number, lowercase letter, uppercase letter",
              validator: true
            )) do |input|
              input.with_validator_hint do
                'Must be more than 8 characters, including
                <br/>At least one number
                <br/>At least one lowercase letter
                <br/>At least one uppercase letter'.html_safe
              end
            end
          end

          # Username requirement validator
          # @label Username Requirements
          def username_requirements
            render(InputField::Component.new(
              type: "text",
              placeholder: "Username",
              required: true,
              pattern: "[A-Za-z][A-Za-z0-9\\-]*",
              minlength: 3,
              maxlength: 30,
              title: "Only letters, numbers or dash",
              validator: true
            )) do |input|
              input.with_validator_hint do
                'Must be 3 to 30 characters
                <br/>containing only letters, numbers or dash'.html_safe
              end
            end
          end

          # Phone number validator
          # @label Phone Number
          def phone_number
            render(InputField::Component.new(
              type: "tel",
              placeholder: "Phone",
              required: true,
              pattern: "[0-9]*",
              minlength: 10,
              maxlength: 10,
              title: "Must be 10 digits",
              validator: true,
              input_css_classes: "tabular-nums"
            )) do |input|
              input.with_validator_hint { "Must be 10 digits" }
            end
          end

          # Textarea validator
          # @label Textarea Validator
          def textarea_validator
            render(Textarea::Component.new(
              placeholder: "Bio",
              required: true,
              validator: true
            )) do |textarea|
              textarea.with_validator_hint { "Required" }
            end
          end

          # Select validator
          # @label Select Validator
          def select_validator
            '<form>
              '.html_safe +
            render(Select::Component.new(required: true, validator: true)) do |select|
              select.with_option(disabled: true, selected: true) { "Choose:" }
              select.with_option { "Tabs" }
              select.with_option { "Spaces" }
            end +
            '<p class="validator-hint">Required</p>
            <button class="btn" type="submit">Submit form</button>
            </form>'.html_safe
          end

          # Form with multiple validators
          # @label Form Validators
          def form_validators
            '<form class="fieldset bg-base-200 border-base-300 rounded-box w-xs border p-4">
              <fieldset class="fieldset">
                <label class="label">Email</label>
                '.html_safe +
            render(InputField::Component.new(
              type: "email",
              placeholder: "Email",
              required: true,
              validator: true
            )) do |input|
              input.with_validator_hint(css_classes: "hidden") { "Required" }
            end +
            '</fieldset>

              <label class="fieldset">
                <span class="label">Password</span>
                '.html_safe +
            render(InputField::Component.new(
              type: "password",
              placeholder: "Password",
              required: true,
              validator: true
            )) do |input|
              input.with_validator_hint(css_classes: "hidden") { "Required" }
            end +
            '</label>

              <button class="btn btn-neutral mt-4" type="submit">Login</button>
              <button class="btn btn-ghost mt-1" type="reset">Reset</button>
            </form>'.html_safe
          end
        end
      end
    end
  end
end

