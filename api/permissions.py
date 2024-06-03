from rest_framework import permissions


class IsOwnerOrAdopter(permissions.BasePermission):

    def has_permission(self, request, view):
        print("--------permission file---")
        print(request.user.id, request.user.username)
        print("prfile-----",request.user.profile)
        print(request.user.profile.job, request.user.profile.is_deleted)
        return request.user.profile and (request.user.profile.job == 'Owner' or request.user.profile.job == 'Rescuer') and not request.user.profile.is_deleted 
