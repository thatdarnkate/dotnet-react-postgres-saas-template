import { render, screen } from '@testing-library/react'
import { describe, it, expect } from 'vitest'
import App from '../App'

describe('App', () => {
  it('renders the heading', () => {
    render(<App />)
    expect(screen.getByRole('heading', { name: /saas application/i })).toBeInTheDocument()
  })

  it('renders the Check Health button', () => {
    render(<App />)
    expect(screen.getByRole('button', { name: /check health/i })).toBeInTheDocument()
  })

  it('button is not disabled initially', () => {
    render(<App />)
    const button = screen.getByRole('button', { name: /check health/i })
    expect(button).not.toBeDisabled()
  })
})
