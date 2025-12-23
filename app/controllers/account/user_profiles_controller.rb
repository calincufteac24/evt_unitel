module Account
  class UserProfilesController < Stejar.root_controller.constantize
    before_action :require_authentication

    def show; end

    def edit; end

    def update
      current_user.skip_password_validation = true

      if current_user.update(user_params)
        redirect_to account_user_profile_path(context: params[:context]),
                    notice: t('account.user_profile.update.success')
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def password
      return render :password unless request.patch?

      unless current_user.authenticate(password_params[:current_password])
        current_user.errors.add(:current_password, t('account.user_profile.password.current_password_wrong'))
        return render :password, status: :unprocessable_entity
      end

      if current_user.update(password_params.except(:current_password))
        redirect_to account_user_profile_path(context: params[:context]),
                    notice: t('account.user_profile.password.update_success')
      else
        render :password, status: :unprocessable_entity
      end
    end

    def destroy
      current_user.destroy
      redirect_to main_app.root_path, notice: t('account.user_profile.destroy.success')
    end

    private

    def user_params
      params.require(:user).permit(:name, :job_title, :avatar)
    end

    def password_params
      params.require(:user).permit(:current_password, :password, :password_confirmation)
    end
  end
end
