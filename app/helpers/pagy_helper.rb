module PagyHelper
  # Custom Pagy nav helper with Tailwind CSS styling
  def pagy_tailwind_nav(pagy, pagy_id: nil, link_extra: "", **vars)
    pagy_id = %( id="#{pagy_id}") if pagy_id
    link = pagy_link_proc(pagy, link_extra: link_extra)

    html = +%(<nav#{pagy_id} class="flex items-center justify-between border-t border-gray-200 bg-white px-4 py-3 sm:px-6" aria-label="Pagination">)
    html << pagy_tailwind_prev_next(pagy, link)
    html << pagy_tailwind_nav_js(pagy, link, **vars) if defined?(JAVASCRIPT_PAGY_HELPERS)
    html << %(</nav>)
  end

  private

  def pagy_tailwind_prev_next(pagy, link)
    html = +%(<div class="flex flex-1 justify-between sm:hidden">)

    if pagy.prev
      html << link.call(pagy.prev, "Previous", 'class="relative inline-flex items-center rounded-md border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50"')
    else
      html << %(<span class="relative inline-flex items-center rounded-md border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-300 cursor-not-allowed">Previous</span>)
    end

    if pagy.next
      html << link.call(pagy.next, "Next", 'class="relative ml-3 inline-flex items-center rounded-md border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50"')
    else
      html << %(<span class="relative ml-3 inline-flex items-center rounded-md border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-300 cursor-not-allowed">Next</span>)
    end

    html << %(</div>)

    # Desktop pagination
    html << %(<div class="hidden sm:flex sm:flex-1 sm:items-center sm:justify-between">)
    html << %(<div><p class="text-sm text-gray-700">Showing <span class="font-medium">#{pagy.from}</span> to <span class="font-medium">#{pagy.to}</span> of <span class="font-medium">#{pagy.count}</span> results</p></div>)
    html << %(<div><nav class="isolate inline-flex -space-x-px rounded-md shadow-sm" aria-label="Pagination">)

    # Previous button
    if pagy.prev
      html << link.call(pagy.prev, %(<svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M12.79 5.23a.75.75 0 01-.02 1.06L8.832 10l3.938 3.71a.75.75 0 11-1.04 1.08l-4.5-4.25a.75.75 0 010-1.08l4.5-4.25a.75.75 0 011.06.02z" clip-rule="evenodd" /></svg><span class="sr-only">Previous</span>), 'class="relative inline-flex items-center rounded-l-md px-2 py-2 text-gray-400 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0"')
    else
      html << %(<span class="relative inline-flex items-center rounded-l-md px-2 py-2 text-gray-300 ring-1 ring-inset ring-gray-300 cursor-not-allowed"><svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M12.79 5.23a.75.75 0 01-.02 1.06L8.832 10l3.938 3.71a.75.75 0 11-1.04 1.08l-4.5-4.25a.75.75 0 010-1.08l4.5-4.25a.75.75 0 011.06.02z" clip-rule="evenodd" /></svg><span class="sr-only">Previous</span></span>)
    end

    # Page numbers
    pagy.series.each do |item|
      case item
      when Integer
        if item == pagy.page
          html << %(<span aria-current="page" class="relative z-10 inline-flex items-center bg-blue-600 px-4 py-2 text-sm font-semibold text-white focus:z-20 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-600">#{item}</span>)
        else
          html << link.call(item, item, 'class="relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-900 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0"')
        end
      when String
        html << %(<span class="relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-700 ring-1 ring-inset ring-gray-300 focus:outline-offset-0">#{item}</span>)
      end
    end

    # Next button
    if pagy.next
      html << link.call(pagy.next, %(<svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 01.02-1.06L11.168 10 7.23 6.29a.75.75 0 111.04-1.08l4.5 4.25a.75.75 0 010 1.08l-4.5 4.25a.75.75 0 01-1.06-.02z" clip-rule="evenodd" /></svg><span class="sr-only">Next</span>), 'class="relative inline-flex items-center rounded-r-md px-2 py-2 text-gray-400 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0"')
    else
      html << %(<span class="relative inline-flex items-center rounded-r-md px-2 py-2 text-gray-300 ring-1 ring-inset ring-gray-300 cursor-not-allowed"><svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 01.02-1.06L11.168 10 7.23 6.29a.75.75 0 111.04-1.08l4.5 4.25a.75.75 0 010 1.08l-4.5 4.25a.75.75 0 01-1.06-.02z" clip-rule="evenodd" /></svg><span class="sr-only">Next</span></span>)
    end

    html << %(</nav></div></div>)
  end
end
