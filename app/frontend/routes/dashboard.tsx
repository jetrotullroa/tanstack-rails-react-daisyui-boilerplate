import { createFileRoute, redirect, Outlet } from '@tanstack/react-router'
import { DashboardLayout } from '../components/layout/DashboardLayout'

export const Route = createFileRoute('/dashboard')({
  beforeLoad: async () => {
    const token = localStorage.getItem('authToken')
    if (!token) {
      throw redirect({
        to: '/login',
        search: {
          redirect: '/dashboard',
        },
      })
    }
  },
  component: DashboardComponent,
})

function DashboardComponent() {
  return (
    <DashboardLayout>
      <Outlet />
    </DashboardLayout>
  )
}
