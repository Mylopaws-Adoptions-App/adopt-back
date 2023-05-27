from rest_framework import permissions


class IsOwnerOrAdopter(permissions.BasePermission):

    def has_permission(self, request, view):
        return (request.user.job == 'Owner' or request.user.job == 'Rescuer') and not request.user.is_deleted 