module PagyHelper
  include Pagy::Frontend

  # Custom Pagy nav helper with Tailwind CSS styling
  def pagy_tailwind_nav(pagy, pagy_id: nil, **vars)
    pagy_id = %( id="#{pagy_id}") if pagy_id

    html = +%(<nav#{pagy_id} class="flex items-center justify-between bg-white px-4 py-6 sm:px-6" aria-label="Pagination">)

    # Mobile pagination (simplified)
    html << %(<div class="flex flex-1 justify-between sm:hidden">)

    if pagy.prev
      html << %(<a href="#{pagy_url_for(pagy, pagy.prev)}" class="relative inline-flex items-center rounded-lg border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50 hover:border-orange-300 transition-all duration-200">)
      html << %(<svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path></svg>)
      html << %(Previous</a>)
    else
      html << %(<span class="relative inline-flex items-center rounded-lg border border-gray-200 bg-gray-50 px-4 py-2 text-sm font-medium text-gray-400 cursor-not-allowed">)
      html << %(<svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path></svg>)
      html << %(Previous</span>)
    end

    if pagy.next
      html << %(<a href="#{pagy_url_for(pagy, pagy.next)}" class="relative ml-3 inline-flex items-center rounded-lg border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50 hover:border-orange-300 transition-all duration-200">)
      html << %(Next)
      html << %(<svg class="w-4 h-4 ml-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path></svg>)
      html << %(</a>)
    else
      html << %(<span class="relative ml-3 inline-flex items-center rounded-lg border border-gray-200 bg-gray-50 px-4 py-2 text-sm font-medium text-gray-400 cursor-not-allowed">)
      html << %(Next)
      html << %(<svg class="w-4 h-4 ml-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path></svg>)
      html << %(</span>)
    end

    html << %(</div>)

    # Desktop pagination
    html << %(<div class="hidden sm:flex sm:flex-1 sm:items-center sm:justify-between">)
    html << %(<div><p class="text-sm text-gray-700">Showing <span class="font-semibold text-gray-900">#{pagy.from}</span> to <span class="font-semibold text-gray-900">#{pagy.to}</span> of <span class="font-semibold text-gray-900">#{pagy.count}</span> results</p></div>)
    html << %(<div><nav class="isolate inline-flex -space-x-px rounded-xl shadow-sm border border-gray-200 overflow-hidden" aria-label="Pagination">)

    # Previous button (desktop)
    if pagy.prev
      html << %(<a href="#{pagy_url_for(pagy, pagy.prev)}" class="relative inline-flex items-center px-3 py-2 text-gray-500 hover:bg-orange-50 hover:text-orange-600 focus:z-20 focus:outline-offset-0 transition-all duration-200">)
      html << %(<svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M12.79 5.23a.75.75 0 01-.02 1.06L8.832 10l3.938 3.71a.75.75 0 11-1.04 1.08l-4.5-4.25a.75.75 0 010-1.08l4.5-4.25a.75.75 0 011.06.02z" clip-rule="evenodd" /></svg>)
      html << %(<span class="sr-only">Previous</span></a>)
    else
      html << %(<span class="relative inline-flex items-center px-3 py-2 text-gray-300 cursor-not-allowed">)
      html << %(<svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M12.79 5.23a.75.75 0 01-.02 1.06L8.832 10l3.938 3.71a.75.75 0 11-1.04 1.08l-4.5-4.25a.75.75 0 010-1.08l4.5-4.25a.75.75 0 011.06.02z" clip-rule="evenodd" /></svg>)
      html << %(<span class="sr-only">Previous</span></span>)
    end

    # Page numbers
    pagy.series.each do |item|
      case item
      when Integer
        if item == pagy.page
          html << %(<span aria-current="page" class="relative z-10 inline-flex items-center bg-gradient-to-r from-orange-500 to-pink-500 px-4 py-2 text-sm font-semibold text-white focus:z-20 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-orange-500">#{item}</span>)
        else
          html << %(<a href="#{pagy_url_for(pagy, item)}" class="relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-700 hover:bg-orange-50 hover:text-orange-600 focus:z-20 focus:outline-offset-0 transition-all duration-200">#{item}</a>)
        end
      when String
        html << %(<span class="relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-400">#{item}</span>)
      end
    end

    # Next button (desktop)
    if pagy.next
      html << %(<a href="#{pagy_url_for(pagy, pagy.next)}" class="relative inline-flex items-center px-3 py-2 text-gray-500 hover:bg-orange-50 hover:text-orange-600 focus:z-20 focus:outline-offset-0 transition-all duration-200">)
      html << %(<span class="sr-only">Next</span>)
      html << %(<svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 01.02-1.06L11.168 10 7.23 6.29a.75.75 0 111.04-1.08l4.5 4.25a.75.75 0 010 1.08l-4.5 4.25a.75.75 0 01-1.06-.02z" clip-rule="evenodd" /></svg>)
      html << %(</a>)
    else
      html << %(<span class="relative inline-flex items-center px-3 py-2 text-gray-300 cursor-not-allowed">)
      html << %(<span class="sr-only">Next</span>)
      html << %(<svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 01.02-1.06L11.168 10 7.23 6.29a.75.75 0 111.04-1.08l4.5 4.25a.75.75 0 010 1.08l-4.5 4.25a.75.75 0 01-1.06-.02z" clip-rule="evenodd" /></svg>)
      html << %(</span>)
    end

    html << %(</nav></div></div></nav>)
    html.html_safe
  end
end
