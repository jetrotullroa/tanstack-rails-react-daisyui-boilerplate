import { createFileRoute } from '@tanstack/react-router'

export const Route = createFileRoute('/')({
  component: HomeComponent,
})

function HomeComponent() {
  return (
    <div className="w-full min-h-[calc(100vh-4rem)] bg-base-200 flex items-center justify-center px-4 sm:px-6 lg:px-8">
      <div className="w-full max-w-7xl text-center">
        <h1 className="text-4xl sm:text-5xl md:text-6xl lg:text-7xl font-bold mb-4">
          TanStack Rails React
        </h1>
        <p className="text-lg sm:text-xl md:text-2xl text-base-content/70">
          Modern full-stack boilerplate with Rails 8, React 18, TanStack Router & Query
        </p>
      </div>
    </div>
  )
}
