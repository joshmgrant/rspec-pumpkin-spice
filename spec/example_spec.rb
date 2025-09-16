# frozen_string_literal: true

require 'rspec'

RSpec.describe 'Pumpkin Spice Tests' do
  context 'when testing autumn features' do
    it 'brews the perfect pumpkin spice latte' do
      expect('latte').to include('latte')
    end

    it 'counts the falling leaves' do
      leaves = [1, 2, 3, 4, 5]
      expect(leaves.count).to eq(5)
    end

    it 'finds the best pumpkin' do
      pumpkins = ['small', 'medium', 'large', 'huge']
      expect(pumpkins).to include('huge')
    end
  end

  context 'when winter arrives too early' do
    it 'fails when snow falls' do
      temperature = 32
      expect(temperature).to be > 50
    end
  end

  context 'when waiting for autumn' do
    it 'is pending for apple cider' do
      pending 'Waiting for apple cider season'
      expect('cider').to eq('ready')
    end
  end
end